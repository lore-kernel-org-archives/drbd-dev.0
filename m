Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824992;
	b=xK9d+8dCCb8Eehm8i6bnChJbOCwaGNljXsOd9pmp+KzUbiCc2lCCmmTq5yyy809U5y7v
	 gvBwst1XPuGp/AqOZogF35j5vESE7a35v9IwK3aio4XURPuIHpLvrVGNPcXZqe1KWnTLA
	 +7v2u3SXBvS9yjatn30faER6a1njaTLMNMybiw6w537b+FFcWi9tr6tO135V5NCl/1USo
	 ARjwb3JIYg+z0UKTD1nQmsiuoiVKk4QewBx0xTf2Ojt+sO5ynxByTR6e8X8d7kbl2Ss/j
	 4UvPzi7w/7D9/rvUsjNgUDmgXNVbQHvjnV7l5p1fV6dvAmaKltzb3PYwEAcF73FxLHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=6Uoz3ZDc0ERkXFAFqDK4hsyI+F1ZSYYzBJviIA5F2tM=;
	b=LjwRIiGjC6k0gzlFNinFHrltZn/lu1q+qgAzQJ4mO5lHIVuRLSETv/WlMFHBaoSEH7vX
	 40dCGcKsqrh9FzzA/JjIBKDieJfrhEnt/I1myvw3nkehut7PRb9kyW4VYSh4YdwBVb19W
	 nBZW1G9eOSAPUQcxkCosAp2ygB/+/E7DRxIJG2/7+9hJ3EBsO0t/XBkTTNiEsphdxy2oi
	 5fl7r/MYAFdKu7mIU42QYlbvjhcZNqoToRZyL47Ly0Hj/jbHiP6IQapu4MwmITk5I/Bk6
	 HB5+KoKgjx2PwJ45nLWFmxRMjW9TIW8tzpFYktD6OPihSGBkl04vM4rx4GcLDp5C6OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=IAHYHh1R;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04BD0606A686
	for <drbd-dev@lists.linux.dev>; Wed,  9 Dec 2026 14:03:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04BD0606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=IAHYHh1R
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38431138772so1389480eec.1
        for <drbd-dev@lists.linux.dev>; Wed, 09 Dec 2026 06:03:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796824991; x=1797429791; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6Uoz3ZDc0ERkXFAFqDK4hsyI+F1ZSYYzBJviIA5F2tM=;
        b=IAHYHh1RdPtkr+r+0mQA4xj4glpLHrHSLNjgM7UUdoVmWOTMLlKQPgQf2C1jq5k6+V
         JO5bUdrDnLbX2Uqtx7qxlSVbYYgSlDeGxjb5kP7vqxAo/Nl+0uAlgx7JfEB508YO5/Rx
         gt9iN9zZ/Usy0C6c1AM3tx4EFu4cd5I6GuFCnsI0y2wkR4lDoCAf/+Ndw0yd6u7I37kO
         maQQ+wcjMSMAH9RDyOh7jSI1ok+l3JxZOXkl0fcfaWemSIzrQJ0IMkNRqCQluPml30Wh
         NIQOqsIQOuO7RWKgpYz2lDs/CH3/VSUR71AguK4DDS/EIxhYFTC65ZoonY/2NyzMdPNs
         h31A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796824991; x=1797429791;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6Uoz3ZDc0ERkXFAFqDK4hsyI+F1ZSYYzBJviIA5F2tM=;
        b=bQRdqam22rfQtmJCozSjbN0LF0dNXk8zp3/9M4Cf19wXwzlfsk4fYO7tyNkh//TyoA
         jy6iCuSswtY6ZJ5R1BAd5WaMnQrKmyYQu13wCBYNXqbim6fBt02l3vvMgWlpOIAL1YL4
         B+xP95gzLgBMQWEfBKzGV0rrXml1vPVoVByVoxQWlUoyqkzwJTFJz8c3mcB3oeHjvPia
         jJfRuy/ZeJh+AblMo849VPMvSb9v0iJbvOGV/9GRW+Xa54tRHub35gz0krS5NGoTibZb
         21X2J0rhP78C7L0nziCyHPKWkTg30C+bd8yE4I61booNgPIBCIhWkCu9jJQh+46DXvvD
         GDkQ==
X-Gm-Message-State: AB4q+uHbNZ+GTGMzEae+zGfs+MskoKi3A6SsZQsvkrVhudI3U0LmnFbs
	ggc6GfaeSRHt9NhDv5BaTVCnsgwsQUe3f+6KbayZZ5A+rj2X3cCoauVjoGO/xIP8v14=
X-Gm-Gg: AZFdTZeCAdgmNp44J+c5R21O++tzUfIjYKaG2T5WrmPWbQGaGT0gBndW8JK8fCnDNjl
	MyFD/Q8hA9WiLe0XPDD2+Yh1z6m2Pa3TYVstIG3pB8WpHFqgspf1J0UNa6jobjdqJEB4oP6DLSM
	APOgyCMoWyDfs4svnxPt5nflhN4pjaUag0bHW7rD+A4GirMI5Ezp1a7pebo8KVJbQ5CYdmgX8wD
	xUTOknYldqt22D2ymBq9R/8X0+eGJk0cDz4z2Ma9/J9AnuNrfAQYsTzY2bqUT93THXB6bGVzcci
	/+p9GDtKf33LA7M3AiTvmmoifRnuuf98HU1iQHqSXseJr29DBmutjZl2wxusDPajxi15QkQjDIm
	EmB+XnIVLaz5mrRh668WpuaXYyjaBkaQiff019S7B0f9WJwdLEk9xSFD9Etf7bLeRwoMwy0rChY
	ylTdve9S2qWDsgeeDLz0eV4UiyQkxPRbbOa4fcy9Wn8IgcCAC1FVXg9zKl0kLdv86aED6BhN5nU
	OmWGPiOPLSMPqz/FnQuF1X69Jrn8hk9VhGIHdn/xqqwJSKW4EMtPxLIXFiD4dFwlyxvLidLe63Q
	EvX/EJXzl3Lop8v4PF6EOF/5ptGwSLoQrKWSJ8HUw9qjDDTs9DVZXMBhBfCr1qM0FmQ/741ikR1
	XRIDL1mmKvDfuntJ3VgpLoQdSC6ln3C5EZmTJOk9MPRo71a5z
X-Received: by 2002:a05:693c:23ca:b0:385:5b47:8aad with SMTP id 5a478bee46e88-389bc5d3195mr2384832eec.19.1796824990563;
        Wed, 09 Dec 2026 06:03:10 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef23cdbsm8385031eec.4.2026.12.09.06.03.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:03:09 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Philipp Reisner <philipp.reisner@linbit.com>, 
 Lars Ellenberg <lars.ellenberg@linbit.com>
In-Reply-To: <20261209113331.1837009-1-christoph.boehmwalder@linbit.com>
References: <20261209113331.1837009-1-christoph.boehmwalder@linbit.com>
Subject: Re: [PATCH 0/4] drbd: fixes for the DRBD 9 series in for-next
Message-Id: <179682498886.6093.13132555855225772917.b4-ty@b4>
Date: Wed, 09 Dec 2026 07:03:08 -0700
X-Mailing-List: drbd-dev@lists.linux.dev
List-Id: <drbd-dev.lists.linux.dev>
List-Post: <mailto:drbd-dev@lists.linux.dev>
List-Help: <mailto:drbd-dev+help@lists.linux.dev>
List-Subscribe: <mailto:drbd-dev+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:drbd-dev+unsubscribe@lists.linux.dev>
List-Owner: <mailto:drbd-dev+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.15.2


On Wed, 09 Dec 2026 12:33:27 +0100, Christoph Böhmwalder wrote:
> four fixes on top of the DRBD 9 series in your for-next branch, for
> problems found since it was applied.
> 
> Christoph Böhmwalder (4):
>   drbd: remove the unused page chain helpers
>   drbd: allocate the connection's digests after its net_conf is set
>   drbd: don't truncate the divisor in the c-fill-target 0 controller
>   drbd: pack the trailing union of struct p_twopc_request
> 
> [...]

Applied, thanks!

[1/4] drbd: remove the unused page chain helpers
      commit: ecb3e0ac033728e1749f1e4222b7ba43fb387e90
[2/4] drbd: allocate the connection's digests after its net_conf is set
      commit: 7198b760ae4f2ad7e5740cbb60e318624788c9a2
[3/4] drbd: don't truncate the divisor in the c-fill-target 0 controller
      commit: 92fef3e21305cfbc588c76ca1184f00eb150b024
[4/4] drbd: pack the trailing union of struct p_twopc_request
      commit: 22719ed5794a43d18b66356e3b3002574660fca6

Best regards,
-- 
Jens Axboe



