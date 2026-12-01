Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796132653;
	b=wTkYgETh5E3MEiVU+bm+BJsNMIDcO3ni6y8Dkfe3FmFVT1HcVfWaixkkk0jnylxBCQrL
	 58f4ZNNwgQVhkw2RsKSr7YBoy3xLlsuYWUh/XeYcvjl5IPl/IBEqScF77gP4PUZ+yhWVS
	 SPWqFqSZrc0oTFMfRjMdyXvoSfjEyQKxTbuqCMViBm11oAZaL14z2FM3yeBI0SyyTXM9f
	 PDC8jqYiTprIWq2Ge1QZuocDdU8zEUo38bi7WPGYr9D3t7xraRaRNOJaZGgzbFMtZpwTp
	 jaHorfz+CS7JLv0X8JEq6VAo0JacZc3eYPHzTDf0LIQTmGS+/flZ2TeO0H/OnnsIhJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=AvNcElBD2iJkgQb+/O1m+8xi5EGw0Aj968To+ujjEYs=;
	b=R9Y+vmdUxhhwi9D7q0Z7goWbZSTzQAqa+AwIryUmPXIrKQ56Yy8gOcoj7C4ScmSqe515
	 foI6S6To+FFX+wRRSQa6TzEDAsZ/PBRGA6Lr8LiPMY/338OQQpATbpKgQ0kNXRXgAJSdi
	 FY9ykTnlpTpUfVgpCc101toemOK8RKOTTz16kXb7kh5eHbI3jq7z1K9PyTCXmVA2EjrMR
	 AFzBK86LqHnjW/gRzGqPZoBW46OV679hat4D+zR2toPGQ6SpXw02Rg5Fk6VGPCCg5HagU
	 awDbp1WHbiNTJ7dqI0eFVH7/95KJmCc0OCNk05OA//rNDghzRBlelSz++JwvULY+91A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=c7JDp3mC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CE97606A338
	for <drbd-dev@lists.linux.dev>; Tue,  1 Dec 2026 13:44:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CE97606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=c7JDp3mC
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6bab10842f8so15237021a12.0
        for <drbd-dev@lists.linux.dev>; Tue, 01 Dec 2026 05:44:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796132651; cv=none;
        d=google.com; s=arc-20260327;
        b=Dxd6dm07HtEQ+ucWQNoDjgLMTrPJNrDrFRRSHLq1A+E3L6EyV0wIVWxKTqnxnipX6p
         2ASh98ukX/egUk4HDC75dhUyg17pc9taTkGg5e7a+1V2C8XUQGHjYS/Oh6qvdRTCoOw7
         cjX87BrVE6D2muCY4YlpQKUBKUAWU6+H8QwPzQSag4TQhfBNdpOclv6nSXEDveMFKVrv
         Otirpbjf6Q8i821ImzmUomQK7Q/SwDhVTg95+5O+AXO4l30Qcm/a7AAtg5Dlul0txrDz
         V+9KYn/TykwD9dNlmtQBfsfBAHSjL5YPVHQVQpMomuVxl3mORqSmRxC9T8U3sCQe6vvy
         2TDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=AvNcElBD2iJkgQb+/O1m+8xi5EGw0Aj968To+ujjEYs=;
        fh=zP9Ontroe/rHrmeJ2cpwnzrlYSnBkIgaDhXCwCdREEs=;
        b=An386r8Zswk5/MhP0m8HOYoFWWIRe4kIVuOW1K76SoCiYaeVzquNRd9wiqUeze2Y0m
         oJ4Plpk7LPLkr9RHug2ZPGJ3eRqjpMtzVuOie3EjdW+S2OTxU2EPU+9EfhMWeEMbeb2x
         MiuSCyxgIeUR7IQcVJ/epAenSvsiU60ZlpfTBK9DVUYGzx/qx87Ti35650BdsbLfUT6j
         l/qA4KAQZ/gKAS0aqTASPvz4Lm8QxYxoONzRSnM7eTiHRtI8yG3+JJw0xTKK+aKxCb+G
         szmASlgGJtEotUp8ld7ALudGd5cGVLvDSMv5QuTUXmvBsdC5r0Fp2BcMV2vIU4htJK+Y
         otRQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1796132651; x=1796737451; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AvNcElBD2iJkgQb+/O1m+8xi5EGw0Aj968To+ujjEYs=;
        b=c7JDp3mClLrsqOw7HkHuo5fNKNiUK8vUEsqJjRtanHyr3DP4ytqYTkcPb0hv5ctadb
         9J6WSd66Oz7PKW89tOBSVFICTamWSpgduIvenscRLvOZCbLSCoxX0YUfuX3VZVFmoM7B
         2Fnc2ieOpDxFTnOybdoZdjjlt3iQG+5PYt6kwMV4ME9N4TPxJwJnHbzM3+LTCrvQ4bty
         Nfc93QcTLsvnRVuPpk7B6/BBXnNHHoZ8V6fVAHnZ1ANaKq6kwarYns9oTyng4nt/dUUg
         mZq7CEDhpBxU8sMmryvxHEW1oqILR9kDzgcn4tmwY/kTsdRyUnHw8q0f2mpo8K3Ij4ix
         U53g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796132651; x=1796737451;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AvNcElBD2iJkgQb+/O1m+8xi5EGw0Aj968To+ujjEYs=;
        b=Vj8X4UK3g2znkW1xc8hNlIKOSjxB/9Z5XTjTW7y2dI6r0Lu6kBnrHsd+OJYHotFS6f
         Nvef5gth0HUdwzbJfCcnISSo+NrRz6s3wWZ7RSoK3Vki2Uhoh5GXaOY70B9npt0+p69B
         gJjb5Qf++FkLXDFacx8XBoxxtD3h9wDAOql5s+xN044DC3/fi0jFkNMUxQDYNz/wy+2e
         0ca5eu/vK5dT1aAuik0QWOxZYERpSxRlm0PqeSWXBZnfNzXS+1jZlhylcIptBf2AEBhn
         Eh4tayDl3T8zVMSfZiUFl/x1JBYb3CYGhXRLlDn98gkMPbISO5LbOMmHlOiUQpfd197V
         R0Gg==
X-Forwarded-Encrypted: i=1; AL+hErE2NhNDb1TvLimsWj8mTBOBAccok08kAP1zW7wYhyxZX6Pf3lH7+rU50Hz+Foznc107JcSuhN14GA==@lists.linux.dev
X-Gm-Message-State: APuU4Z/kKBWchG6v/roJaKZL3Bmnbo/pUlyfQD+F5yzQBXN1KLe8Dj+z
	XHt2jXHrGxRSJNKdzGvEJGeFc2x5H768XlQ7P9VRvvUlSX+wWZd1GXhugyDL/8ktJPJSRw43rT6
	2Nh6tYAq9B4DP1CEnIhIw6R8ecLNhwrx/GKjQGTuaQz2dK7dQJGRTrKVZ7Q==
X-Gm-Gg: AZFdTZef4WGexCDAHA+hlTkAUKZ1J/QOv77Z3sJtIZPbCDvkuZ5JvX9/jjluzmg8sxB
	+e/aGPlN1i6lfvyHyz+E9xSA9J5QQlDtkB3GH8pcsiIeRN6vsgrdOFq1+SzoggjMYm9fHEHv7E1
	8fQAH5cw6v3kfxHnftDMHOrYdNVVSfI17OtQGI10wYVjM0BReSWNVbnHFUE0NqajeMU3ZdBZkDb
	Tz7N/ngbyXpSntPMq+4omBZbbFXKLBSFHHD3zgFdoWBMSbvaPdF1aXY3xxbHeg28av81DPPTzvH
	/1bx9DMvyv4vTWVYAUc8jKiiHKCu8VKwkTtxovJbzstzen+Eao0uycGYUhqxI6dlOyzkDLxQkw4
	J9zJlyfnJEaOOJyBhyi8rtj38+RX7Mn7SvCumCC8+Vc0TIZ7dkPzFEsfHBmk1y1JNM80gML0lAH
	+ZABihBMaI6IVjAg==
X-Received: by 2002:a05:6402:42c4:b0:6ba:1355:1b3c with SMTP id
 4fb4d7f45d1cf-6ba37eb19f5mr26019157a12.16.1796132650626; Tue, 01 Dec 2026
 05:44:10 -0800 (PST)
X-Mailing-List: drbd-dev@lists.linux.dev
List-Id: <drbd-dev.lists.linux.dev>
List-Post: <mailto:drbd-dev@lists.linux.dev>
List-Help: <mailto:drbd-dev+help@lists.linux.dev>
List-Subscribe: <mailto:drbd-dev+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:drbd-dev+unsubscribe@lists.linux.dev>
List-Owner: <mailto:drbd-dev+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CAAiJnjo+how_Znv+YBVEQbSQ79iMZMvNBxziE8hhNFMbk_ZrMA@mail.gmail.com>
In-Reply-To: <CAAiJnjo+how_Znv+YBVEQbSQ79iMZMvNBxziE8hhNFMbk_ZrMA@mail.gmail.com>
From: Joel Colledge <joel.colledge@linbit.com>
Date: Tue, 1 Dec 2026 14:43:58 +0100
X-Gm-Features: Aa3M54oZZET3gRMsvSwUtsvA7prQ23o_0SnCtRTtCUVUMQtOmoT6OR3ANbASqdA
Message-ID: <CAGNP_+WOtgrkSZ10sB-SqWQ2udDy_EkRX8jSgWorX9OHFrtf-A@mail.gmail.com>
Subject: Re: DRBD 9.3.5: False FullSync ("AL disabled at crash") after promote
 without write I/O followed by hard reset (even with al-updates yes)
To: Anton Gavriliuk <antosha20xx@gmail.com>
Cc: Philipp Reisner <philipp.reisner@linbit.com>, Lars Ellenberg <lars.ellenberg@linbit.com>, 
	=?UTF-8?Q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>, 
	drbd-dev@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi Anton,

> Summary:
> When an established Secondary node disables local AL updates
> (disabling local AL-updates (optimization)), is promoted to Primary,
> receives zero write I/O (leaving gen-obligation in ARMED (promoted)
> state), and undergoes a hard reset (IPMI/iLO reset), the on-disk
> metadata superblock retains the AL disabled flag. Upon reboot and
> reattach, DRBD triggers an unnecessary FullSync (AL disabled at crash:
> all blocks out of sync), despite zero writes occurring while the node
> was Primary.
> Explicitly setting al-updates yes; in the disk section does not
> prevent this: the secondary optimization still disables AL updates on
> disk, and promoting without write I/O still fails to trigger
> drbd_md_sync() prior to the crash.

This looks very much like the problem fixed by the very recent commit
https://github.com/linbit/drbd/commit/a5ada0e685dda4b7ca9d6931c9fd3d834eef2b4d
("drbd: write the activity log before a Primary records a crash").

The fixed will be merged to the DRBD master / 9.3 branch in due course.

Joel
