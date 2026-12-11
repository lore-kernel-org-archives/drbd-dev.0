Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011518;
	b=k+D56GNFyDG4lDfrOq5IdeBvXg+lQ/H7UMxi0wVce2kOJsH1wZwxVegDV3eABo0tz5KJ
	 TiLpsfY1lMQfcRwH0/lm8FWOUAF5FLpHWk4nQqiDI5HGXLHbStjquOJ/Fk/kn6CIVFtHo
	 WiHJROqns9OYbw+hNoY9G+YjlmEBHZcJpsYKN6Q0RMN78/GyhOM+3eblkfjh0cdZzI0c/
	 dQb5yMI1PCSQQRlJ2pUlD9F0F13SiQ6B6gNJA/GLqQ2Jb1c3pVtkLd5a5tYLIDDm0OHAx
	 tUnXVx/aanXoh4WHpYfKXu63IEpWykdAE0iXQXHgYuAYW/UsBq57p8RDjZEch3Tbzkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=NLPBvCk/6plIdfxHC/k3xbEdTBeUWh9AkAvyssTA5BM=;
	b=3rWjTzZ7gns0j2wOlx9r2+RibTTp3BN2lrAEXyKYPaJXPRoZcz1xgIOeXwmR5SYydEfc
	 nZ5yyyIGmyySwhbBaWe+2a8kWT3zetl5GtApfWHfO1yls/Bhd0+Hm79QN/P6O1VW6j7u+
	 LG8xxRIVoRLsQTA837BvTi9+2IGokLfUu3oDaSyOt/clHNd2xvOEFWovqUIw5eAQBMPST
	 QtciJByxQX9X8OIxJHmN2A41rP9TEmmvsHQOl7LriCpmIdWC9PZxcyjCS/r49fBAthwWh
	 BzyQpWYoDkNR08Gf8iDWN7aNfbMa7eqAQXPnokbdutyzHQUWgPZ6hCP1EV8l6qoEP2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=CNc28GdN;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D816B606A690
	for <drbd-dev@lists.linux.dev>; Fri, 11 Dec 2026 17:51:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D816B606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=CNc28GdN
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so7023785e9.1
        for <drbd-dev@lists.linux.dev>; Fri, 11 Dec 2026 09:51:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1797011516; x=1797616316; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NLPBvCk/6plIdfxHC/k3xbEdTBeUWh9AkAvyssTA5BM=;
        b=CNc28GdNCALtqEiwvYeDvO95W1l4a7hNls9/IA7hsYYT1VKuPLvGD1S6tTZpElYsOQ
         BeEmSp5G7WPbDR/nfDsIOSuxjn8W5FUNsvWGGa4gg/wTGeXNPd0ROnSj3CPzGXxS68Z2
         jELgF/E9Qa/d4TWtFlJ7xGapgNDgoh3mbQinjSkQv5ZzgoUwIGYGwrcnb6yO38hiOoG+
         t83U29Tk4cFm6DMGIAQWJFDmq910mFqkFn20wxaTqUXXKpizYy8/zUWXFNUpKWkwjhbs
         eWFCSXiflsy5nj3Bckkl+TSVa7p4ZAUugh23KET4pPtMxabXsOAunlB6Jl7/DTaBDTyK
         0rmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011516; x=1797616316;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NLPBvCk/6plIdfxHC/k3xbEdTBeUWh9AkAvyssTA5BM=;
        b=Grg67ejK3ZGGC9vOouJ2fP2YnVDsf6mM/McFkehJBJKC235g9a/auXeJ/sxLl6JhjL
         S0Ezqag2jScf5FRlt2EUiKHjqv5Of2/30jvgmF27bzmS22nP4WyLAxZ7f9+yFNMZG4wl
         OV92NmZQ1mwnpG9hH/twXkDZKw6gjzbblMRYs7itkPCazsb1LLrpgaJ4CyJgu3V0hQsu
         qsrTunfFQR/bAMeTlmcqOK8ct8cUkqm1VZVn/9ajoA4En9mqDuqlQHx8+FfA1YG6NowQ
         DjmO/dM1CpuIVVmeyOJUnZig97nWQAj0SUOnAWYNY7+Ojf32vZknp47nwzdNa6kp3jfP
         d6uQ==
X-Gm-Message-State: APuU4Z9oxFHNYexER0JwPWugsryAKxruAhmxCHmmPqALGTB4ITNzoQg6
	mSAHO06lyRvpGdcLp+Y3dnd6PT8x2H1TAepCKLXfFk8xTZQMc7D4oCLBvokLLRVbbhY=
X-Gm-Gg: AZFdTZdgLZjpb1UxpyIepXqYbbvrZiOsxDtt0mNTeTF+c6THtv6CfOq3lLKr2mKeR7Z
	Byh0NTklScfw3nHB81xj+oY/KC51LyVmPXid0L7F+M3BZkTK/cZR6E73Q5hPVEqNQCNQwuPanj/
	QgLo33NZnYPVlgBjmVdysQWLFw0nab+6Xv14rf+xJjc6JGj70dlxa9xg83dAbVJlXbT7XmsQ3AI
	dMGyRev/G3SfCF98LVbvYpk1TQXqXVVId0Ep11SCeRZU4vOdECbK8K90o+KCfvqKA1MAuZ7N5df
	2aG+FJ9XFrOAmfxdoKlX5AkCkduqpPDkE1GQQ4LMGaUuOOUjs0uAUQw9qtjX/28K1ylTBYfypjY
	/E18jY2hd782cfsjLRSaoeqHC04GPirvLOK7USwDMs7h8DSmA8CK9nDg5U8jrZXTRIXvbFt5bQa
	KGm6kMfYXfplOyQrEcpXtg+5ibgbAabHxWp5wHkyZGve4WuT046xLaEzeaeHggYH29GNs95X2i/
	zl3320YwQuoJQLiEbnHmz2fLPynZcoag7H5kLk5+xByFYvTV3f73coayAk0nh+R9tmqhitLIyHs
	CiGlCb5VnPC/wTB906fVRzUMsd8mSUUyeQcnzEBDlUK5Rh/RbYcCYDcoPT5bKYyC2HKgO22/iA=
	=
X-Received: by 2002:a05:600c:620a:b0:4b7:6b96:e431 with SMTP id 5b1f17b1804b1-4bc27a3f15bmr66681985e9.28.1797011516275;
        Fri, 11 Dec 2026 09:51:56 -0800 (PST)
Received: from linbit.com (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a781f4asm64871345e9.6.2026.12.11.09.51.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:51:55 -0800 (PST)
From: =?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Philipp Reisner <philipp.reisner@linbit.com>,
	Lars Ellenberg <lars.ellenberg@linbit.com>,
	=?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Subject: [PATCH v6 01/21] drbd: mark as BROKEN during DRBD 9 rework
Date: Fri, 11 Dec 2026 18:51:26 +0100
Message-ID: <20261211175147.688458-2-christoph.boehmwalder@linbit.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261211175147.688458-1-christoph.boehmwalder@linbit.com>
References: <20261211175147.688458-1-christoph.boehmwalder@linbit.com>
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

Mark DRBD as BROKEN while the driver is being reworked for DRBD 9
multi-peer support. The following commits restructure the driver
extensively, and intermediate states do not compile. DRBD will be
re-enabled once the rework is complete.

Signed-off-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
Link: https://patch.msgid.link/20261206233942.344522-2-christoph.boehmwalder@linbit.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 drivers/block/drbd/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/block/drbd/Kconfig b/drivers/block/drbd/Kconfig
index 495a72da04c6..b907b07468bb 100644
--- a/drivers/block/drbd/Kconfig
+++ b/drivers/block/drbd/Kconfig
@@ -8,6 +8,7 @@ comment "DRBD disabled because PROC_FS or INET not selected"
 
 config BLK_DEV_DRBD
 	tristate "DRBD Distributed Replicated Block Device support"
+	depends on BROKEN
 	depends on PROC_FS && INET
 	select LRU_CACHE
 	select CRC32
-- 
2.56.0

