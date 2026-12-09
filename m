Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816018;
	b=aOUfAEIOfI7Gq49Nx8n8MvtpNl4Ni+9/m3Vwn8X5Qh/ueyaJ3ZmRGdboTjBQwljbk4oX
	 Tn9jsxYNAXGmyZ91TCEe1UI6/0KsIT+mFqj93TByZZGvzNz6UuX2Ch/HynCeZ1kRYmj4n
	 8/a4kY5/neg6m9931MzraZ2rlKfAeYi+OwFDJ4ryh7+LHGsXUCeJyKf/hvrnRD21ZKEKP
	 BI4QQN79x/p8ftSwZRdUhAcAu0twCD/eoO8JFfAYUHPF/DQuqufKyzzOufKDWyyukhtwV
	 bHkDpqnjwbx4d+cJFvw/qwRj5lge6FZs0zXDddSLg7a4Q4UnJtNZ0IkIIWVHoYy6Uxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=hwgU/hc6y+DmhNOSxd2TrMaOwlhKN/sHojKtl1xTLEw=;
	b=5ZL7BIFF7GpR0hcDU2AAyZZ+B1qcj8U+LmiiJN5l7ebWeVX94Sc09IJXHyGWG4rbvxfs
	 XevzN4hI5XSL4TB2YFS730SlEKLmmjNE0eL/IZ8VNX/xVAjd7uMhz3Sjz8q9lzyHFm+6R
	 7Wrt4LjnZv3gmQoS7EL3AiLZwm3FbRP0wTQYuqpCmhgNTbrCxr0VArDeJvSYr27vEDRYP
	 NCluJ2AlzgYlxdiRa8FPPHdY0F0gxEwIeoIq22mnTgtIw9aTLzG4tVzkz7Rny+zahbgKl
	 tsHrNAq5+Dwda2d+94Z+XGBei0hB0GWpOlcob4NtiZKq98bG3myYPqX9oGzAKbOs3nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=CQPnJsy+;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67D3D606A6A2
	for <drbd-dev@lists.linux.dev>; Wed,  9 Dec 2026 11:33:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67D3D606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=CQPnJsy+
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so593285f8f.3
        for <drbd-dev@lists.linux.dev>; Wed, 09 Dec 2026 03:33:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1796816017; x=1797420817; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hwgU/hc6y+DmhNOSxd2TrMaOwlhKN/sHojKtl1xTLEw=;
        b=CQPnJsy+9WvbLUP2u1skMMoXHUYFC+5PZRM8r+r/pbM8YnHLblfAMty7eB7vQTsHL5
         6MRmFJNKiF+XNiAzz0kvEQ4MWVxnGjBxdRXKUDk+uCKoYm1IXrAQ1fPHnmxqbipjX8cL
         f7iQKSGeMaUybt5KtIBoRml8JbRN9YSjHZHmR/sibFZRzH4ydtBzXlBeNiiwvBWyTth7
         0Sn5FYD6ivmgv0Y3DPn4btYUAjzOlegiPMYAvotNOmJ1J4VulVNPTlJCiITV57gBo68t
         OlYuubPgWVhMyl4Cs2sAb69xBi8EL++Fm47KucFzH4nRlo8LWZWqPDDXXns0yBuQ/Sud
         eVFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816017; x=1797420817;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hwgU/hc6y+DmhNOSxd2TrMaOwlhKN/sHojKtl1xTLEw=;
        b=iJ+hc/dYzac3rAdpDGthA8oNrl3DwWyTnFmzn1CekQ1vAg/P2CxWH7AHZqZwGRAPQz
         OaZqsPcdD90qLZvaMa9yjATDpZFb/LdrGUPEgrcTQ6JDGgvIXmwpbQKNzzC67wWfrl8K
         XdLoMOB5zK+6ATYLDWwjbz+zXHM1n2uEOW/cIfpJIpVdRgjZlzGksB4Eti8/aqJ6DsMA
         5K1GMEL/CGVRbTLhA5bG+f0quOio71Ts1CCZUr4ts81GSvNY/RfFHpqENJb1dyIoVVN6
         4ngK7yMyvgQtEoZiqPxOhJPHpBG9p0p1fJyv8mNxFZdAHZRVjRdt2sP5udBo+KCZoMgZ
         ey1w==
X-Gm-Message-State: AB4q+uHX+tQBW9CilLc2tAOvoCtUktfb9kJZjlgDIWIpHY5C8RotsHIv
	eGtrDsNoXOndcr5bhFWAiEocTHYWmuIXD6pw084IUKIHV6Dhq4hT/fd/9A3fTTfV2Kk=
X-Gm-Gg: AZFdTZdIdo4dVpH09aOCev4arlAFzbLaFbUHeMDinF3LG6djkvucSxWT4gytejyvhFq
	I10PgJ+vqZVzvHnUzaWBStSgywOvyHBd8wLTFUyuVHtcx1hdHBA4DqCrQIuCmsoWpXN4SiyTFgi
	/CGvJvDUgL7AKUKfa9Nwm9a9i9XQV/np3zarJYPSf4GTHG2hgDloOfZQ/X+d6EAIHGJOc9SUw0p
	n3ACtLjd8NRftgeW1LGQVn7m5iyvQ64+eri+6rYL5IyiTnUk6qJPfRKu6gjLRLLiNJzEiW3fjSB
	IC6XB30yFw8N2tQotDpx3gMZA1dAKIVTODEi6yw0AG27Qmzj8dJidhTU0oCCWhX0BKjhDKZbQ8p
	Nzu/6lfcTtNTGyHao3uDP4949gbjAsMp8dNvpm5N2BS4m8FxYlbgVc51xtW+9TRf962XDce7/QA
	hLtls0ld0YhaBj0et0EFtFUFxD5pHxu0eBphCR1oBYr5sYRjzFh70vRpS+kz81WT0em+PfFJPnd
	kVzyqQNLD991c7JuaOB8n+pml7DY/otyvm8MP0bgqyj1eWimhwkpbwUZ3IGlzfYs4xU/eo0wjOO
	i01tHUs/EKe5NUQoHGTwrjgGbTY8hcwlITArZmVYkgamYgrhw3nUhRx95dEkx3QhKf52ylZZkg=
	=
X-Received: by 2002:a05:6000:45c7:b0:4a4:d03b:ef34 with SMTP id ffacd0b85a97d-4e048798790mr2853289f8f.17.1796816016874;
        Wed, 09 Dec 2026 03:33:36 -0800 (PST)
Received: from linbit.com (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a0584cfsm6083450f8f.54.2026.12.09.03.33.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:33:36 -0800 (PST)
From: =?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Philipp Reisner <philipp.reisner@linbit.com>,
	Lars Ellenberg <lars.ellenberg@linbit.com>,
	=?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>,
	kernel test robot <lkp@intel.com>
Subject: [PATCH 3/4] drbd: don't truncate the divisor in the c-fill-target 0 controller
Date: Wed,  9 Dec 2026 12:33:30 +0100
Message-ID: <20261209113331.1837009-4-christoph.boehmwalder@linbit.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261209113331.1837009-1-christoph.boehmwalder@linbit.com>
References: <20261209113331.1837009-1-christoph.boehmwalder@linbit.com>
X-Mailing-List: drbd-dev@lists.linux.dev
List-Id: <drbd-dev.lists.linux.dev>
List-Post: <mailto:drbd-dev@lists.linux.dev>
List-Help: <mailto:drbd-dev+help@lists.linux.dev>
List-Subscribe: <mailto:drbd-dev+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:drbd-dev+unsubscribe@lists.linux.dev>
List-Owner: <mailto:drbd-dev+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

do_div() takes a 32-bit divisor. duration_ns is capped at
10 * RS_MAKE_REQS_INTV_NS (1s), so duration_ns * 10 reaches 1e10 and
is truncated once a controller cycle lasts longer than ~430ms. The
controller then computes a wrong fill target.

Fix this by using div64_u64().

Fixes: 7ed52b81a220 ("drbd: rework sender for DRBD 9 multi-peer")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261209114023.KgaWKG5L-lkp@intel.com/
Signed-off-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
---
 drivers/block/drbd/drbd_sender.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/block/drbd/drbd_sender.c b/drivers/block/drbd/drbd_sender.c
index 4c1f53e116e7..23d8a9c05040 100644
--- a/drivers/block/drbd/drbd_sender.c
+++ b/drivers/block/drbd/drbd_sender.c
@@ -946,7 +946,8 @@ static int drbd_rs_controller(struct drbd_peer_device *peer_device, u64 sect_in,
 		} else {
 			u64 tmp = sect_in * pdc->c_delay_target * NSEC_PER_SEC;
 
-			do_div(tmp, (duration_ns * 10));
+			/* duration_ns * 10 can exceed 32 bits: no do_div() */
+			tmp = div64_u64(tmp, duration_ns * 10);
 			want = tmp;
 		}
 	}
-- 
2.56.0

