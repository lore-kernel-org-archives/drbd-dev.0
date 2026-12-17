Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797476970;
	b=hI1izuZtRp4wL/KfkgummsaELBxijNkCmXgh5rJxZ0EQ09sWBu3wp/mkijZu8MXV2fd7
	 a7MDKpz6eogBFeBQain1pYxzPNZtoAH8DPDQk9IdRWniOjVG0kFhy+nmmJL3U42pqoloT
	 sgFX9Fzeg1i0jQFo6gE8ShM9CUa37089FelPNKPrSpKvqnUkwN9VRvQEo3qyFsttjyt+k
	 glm/P3nSOpt4WO0GblF0UVAELEioEkn75XZ1ei/TpVwoE1ewRhaWYD5vi+3wH/QW/AvHr
	 vMF8VIp89amu1cJXEcVZmt77d0J+vVwnUNsZwqIi/b1Rf2OjKe0A9yAwMK5mGdsCFiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797476970;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=DunivYlBM09OvpHlQ/fZ4VaSvLTUVZavUuN04/JN/js=;
	b=xgewDG+qnB6E6Vl0ztwOCQ6L41lSOsSM5pjZSsVFw5X6EgFIXEUqVhAlIX3MNwJg0iU3
	 Ws/L6lndL1f7scwIOdVnd/9pI9ko8L3JS75Z/A7ogjNOXA5v/GR6urPF4DsEmIdZuLfVz
	 UaYZ1v+ZwxrDwgoAQZhUWiRnQeepn9vF5gD3m/BTDUKpVVcXy3TFYzWrQqEvQ9/URhkvi
	 ehteTA4/f3p2i5hB2+LGQvnS2jt/m6eYxJxdYLm/2x3T2FoxqVgB6ZRODmsY2WtrjkAzT
	 Q+BWYStcKbDvKUJdG36fwS8KdJ0h854I+qHr9k8MuKMY/FDIwcC35gpjy/sOnrPzPqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="S/T5ptqz";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.173
Received: from mail-oi1-f173.google.com (mail-oi1-f173.google.com [209.85.167.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ED29606A31D
	for <drbd-dev@lists.linux.dev>; Thu, 17 Dec 2026 03:09:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ED29606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S/T5ptqz
Received: by mail-oi1-f173.google.com with SMTP id 5614622812f47-57e4bd7fb1eso136045b6e.0
        for <drbd-dev@lists.linux.dev>; Wed, 16 Dec 2026 19:09:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797476968; cv=none;
        d=google.com; s=arc-20260327;
        b=KD+7WWxwTMmzbkk6ip0kMl7WwCDv6vewljr0fEU7oCTgP0ZaxaBghhKP92Llfq91cA
         PSmsTJ4mDwTtCS1iZc9oAlJTyUKEqrdADkNheYGQto20hap+2eelWfc5cCkt850KSeAd
         0j4AHOxGnHITOaU1ctIXaWeoPKep5mUiDYPnx6oAHJZjvtYox4/ZzzpXuD4CYp3DwvlY
         W7aiZuqoFuwIzJmLpssCzqNAF82twJPdswk6AzqJ6a27fjdcV1kPasn/SxWkyM6b9PBS
         QRtPGPJHaqKAlLh269ZF8z+AwN875k+bgoP0ZpBxcIPMMB7gqn4/071rWyyvQVWxd75l
         7FXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DunivYlBM09OvpHlQ/fZ4VaSvLTUVZavUuN04/JN/js=;
        fh=K56Sx6J8qrA/fKjm7civWF5LlzlecyoaIqD13+IukC4=;
        b=hA78ZYWMTl+2LqhFflkNwcJSzOdt6D+J5emiaMPtD7LK0Vg8NosYvRnu1qFjKLQpOn
         yzGfoZ26UtVtm9pGpj5A2Ui9lwGZGgFZXLmLlGMFu8c8SZwSnovRLSrwn02vLLnAo6Rs
         hmETPpuwy69u62BfUjZOZwQMxWQViskRLc6XLeROidMYWTufcUFTV44Eom9Ld1wbzFq9
         zK9oHoMJsTWar7+RoT/9KHqzPQ5clgdHXZQZ68UPqPAwRyuc0JYCwoBNlRbWkX1Yvoe0
         YCnhRO1wbaRLOO9LAm1zubYKzqbjluWYx6gP+PE1Ck53xWCdby/QbcZf3FAkL/b8q6g+
         uDQA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797476968; x=1798081768; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DunivYlBM09OvpHlQ/fZ4VaSvLTUVZavUuN04/JN/js=;
        b=S/T5ptqzdVKFCRjPcGXrh6sri6nRskY+TqYf/+FoUYKsuSSJQToG1O/RKVjZ1bKYtb
         eBOB9BLWDAWxscFBlh/8+U8s3FHy48YYD9uxBlx+qBO4QSfYB5VyceozDZVaFx17XLjm
         4fqPR72NsnmGRimrFqXk+NUL39RBkH7LY+pycskO83JQQkyOhlii3wyVM+st4P7ToGaw
         JWZD1HR4xTQW8uWDPAzBkZIj4Nm/gfhAoUXGsxxBteYEulTf4bZF1xeMPER6b6EYnyJa
         rS1THV9e2Sgi/IJq1YykDFCKns/XhDbOgVQXmq/PGkecBHwSB99u2pVMdkNBr8OzWYMS
         0QSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797476968; x=1798081768;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DunivYlBM09OvpHlQ/fZ4VaSvLTUVZavUuN04/JN/js=;
        b=vGopF48Ii9WvsgnJEpIBhtaB4vGrMgfBWF1tuEOozh3n2RPS3q9qAXY9B5M3fisSah
         SNMHR3oHUndOZqu8d1ep9qSaaL6s3oZwlOLKO4+z8VLc8Wx8B0aSxq6uiGhPz65cpuxy
         XhPaMYA61Go5ahleE1w9Y2DU46gFRYl8n7o5ccxnBy+rHD7Fh2Akm+lGXxyTEnxsBp48
         rwurPCIi6qZabc3YprFJZmeFIGC2GlYeFo/cQMlOdOJXqA+LheuZqnLBHh5ui7tIHE2s
         QtBTx1GX0F3XZmU6ZMhMnlr9vdsXOmXIAZELrw0mysiQpdxsHI3jW4eDYjoqPLYZz6ha
         PJ9g==
X-Forwarded-Encrypted: i=1; AL+hErFERqmjkc954YKpR5v323emQn+yY5i0xJ3yN4HZWdjtdKBYKPiEq8EFefTGbOGDDr1p4z5qmrllsw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGEXR3sgaSRzzP3xhNommnRSH3qSyhZFYzJIk24xRYS4V76S9El
	cnzlLTQL6H7bf4ZGTEnEdeERU6JwccIAR/Urci89VHAEButNxukBI0XfqscHpkeZluUSc8BeSmt
	iSE8kJfoorWr0fFrNyv11JvSRStuPJw==
X-Gm-Gg: AZFdTZdWSJvuZylq9wzvglnPnS6vkTdrm+k9+eqPcdHWKHI+1fyPd1kCzMmGTVKiHDS
	PvQScnwSTshpcLNs0Piye37KUxGTv4emagOspzm/BVqizqURZmJMRbCcHwNEd34AhK3KSjexTSc
	7SYWYTQ1ZpBRzdQ+hG/tdDAUhMZOlHNlb4ax6vyqbyRr/FZCVnkoJmyzVTvc7eCcD7FnNiVHAO+
	yRQIMUi/VJqK1b/shKQzdQFwvACNytv/jPp+HJZd/kqhbcprmgP78mze2nGvWdYj3Vpoea+zmMf
	gAV0dfmGMO9rVGaCbxKrfGoFH+wjtmQAhuTZzvWcbm+RSl3FxfpNtcnHbI2+sQre878vhS6opCH
	jvpjG2Sgsag/1K8aQNweRzcgaw0FrpgAqP4ShJOis/nnDecP8vZDwoXd5
X-Received: by 2002:a05:6808:1a28:b0:573:bf91:b218 with SMTP id
 5614622812f47-5826f2a764cmr315908b6e.2.1797476968484; Wed, 16 Dec 2026
 19:09:28 -0800 (PST)
X-Mailing-List: drbd-dev@lists.linux.dev
List-Id: <drbd-dev.lists.linux.dev>
List-Post: <mailto:drbd-dev@lists.linux.dev>
List-Help: <mailto:drbd-dev+help@lists.linux.dev>
List-Subscribe: <mailto:drbd-dev+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:drbd-dev+unsubscribe@lists.linux.dev>
List-Owner: <mailto:drbd-dev+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261216061803.397-1-dangyuyan0427@gmail.com> <DNMIBLXD904I.U8A1UQQ92SQU@linbit.com>
In-Reply-To: <DNMIBLXD904I.U8A1UQQ92SQU@linbit.com>
From: yy d <dangyuyan0427@gmail.com>
Date: Thu, 17 Dec 2026 11:09:13 +0800
X-Gm-Features: Aa3M54rqWTPZv41W_WfJCrYjlDdsvn2RYR7bLdabJA1tn1OA8nN8eAHjO0PGn_U
Message-ID: <CADCevRYxDzpgnnq=AENpYnuxkdPpfKU+TGnKx24PYUJza6Xpyg@mail.gmail.com>
Subject: Re: [PATCH next v2] drbd: fix peer_device conf and rs_plan_s memory
 leak in drbd_create_device()
To: =?UTF-8?Q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Cc: philipp.reisner@linbit.com, lars.ellenberg@linbit.com, axboe@kernel.dk, 
	drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

done

Christoph B=C3=B6hmwalder <christoph.boehmwalder@linbit.com> =E4=BA=8E2026=
=E5=B9=B412=E6=9C=8817=E6=97=A5=E5=91=A8=E5=9B=9B 06:23=E5=86=99=E9=81=93=
=EF=BC=9A
>
> On Wed Dec 16, 2026 at 7:18 AM CET, Yuyan Dang wrote:
> > In drbd_create_device(), create_peer_device() allocates a default
> > peer_device->conf (32 bytes) and peer_device->rs_plan_s (128 bytes via
> > adjust_resync_fifo()) inside drbd_create_peer_device_default_config().
> >
> > Tested on linux-next (next-20261211), corresponding to the DRBD 9 rewor=
k
> > series ("[PATCH v6 15/21] drbd: rework module core for DRBD 9 transport
> > and multi-peer", Message-ID:
> > 20261211175147.688458-16-christoph.boehmwalder@linbit.com).
> >
> > Signed-off-by: Yuyan Dang <dangyuyan0427@gmail.com>
>
> Thanks for the patch. This should really have a "Fixes" tag for the
> mentioned commit (and also the netlink commit, since it fixes something
> there too).
>
> Fixes: 0375d719bbc3 ("drbd: rework module core for DRBD 9 transport and m=
ulti-peer")
> Fixes: 4e54202c982a ("drbd: rework the netlink core for DRBD 9")
>
> Otherwise, the fix looks correct.
>
> Reviewed-by: Christoph B=C3=B6hmwalder <christoph.boehmwalder@linbit.com>
>
> Thanks,
> Christoph
