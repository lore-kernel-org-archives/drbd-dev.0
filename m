Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796600393;
	b=X6fBrboDEYVlsc7T3HUoBePQRv3FHacQyTp7lI4q3X5jCtR6wWmn9SueqqdSrCdW/+sD
	 pfXRrCKGiTOZ6WQm98l5MrlSonEvXG711VIaM665YHu9ixYe/FAnfxHs8SwgtmB880fvB
	 zQfBqQQDm+t9MX1poHbSHi6bjiDIYjhYqlrBPaz29Map+C+Fxdp5C3/Wu3zSAxFdIHyAl
	 f0go3Narse9md6Oa60dm+ijfXKG9k3E6/5HXH21ew2+o436oYBtYhoLtpFL0RyzWWA4BJ
	 UwUCwQCBjSzLa+hSkCxryBFdvGbeN5EmAXkSCMUMpJ6oCWk8/SjQd1rMsALbCCjaROg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796600393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=vhkFSXBg3GgpQvepNDJMBuRf8NhXV0xRBkRjdJ1kVu0=;
	b=rVspstQrlnEXIWVVuvT1v8rTnr1li170JFKrVc6wZ9ToSnm1BwTxLre7Lqy26DHz7dhi
	 TJL13WVfJ1BBgVsgLYwcEXxxi2ZULnynrcz07bGlwrWXpbMSVzbCfVTvYUvLjL9w6Ucxe
	 kFHuX4EgMb8wNDX+ON0XYFgDwTTPXwpJgOTKmR2ABo6FJXIdmCqjRlHqYNa7W8z1LQVK5
	 Lt0zb08LC/zq6SaEHraXeD2Ie31YnYjvxCPw/dTsB4iocHldWl1dz52A3HBBQ/5IWOmLF
	 9uLA6AnO5xRh+ylbrH54mCj3o54+b1tVqfsTlfWGjkXHIgJtAAM2gelaKGTaINqPYOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=hWfnFl5L;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A886C606A33A
	for <drbd-dev@lists.linux.dev>; Sun,  6 Dec 2026 23:39:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A886C606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=hWfnFl5L
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so24288915e9.2
        for <drbd-dev@lists.linux.dev>; Sun, 06 Dec 2026 15:39:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1796600391; x=1797205191; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vhkFSXBg3GgpQvepNDJMBuRf8NhXV0xRBkRjdJ1kVu0=;
        b=hWfnFl5Lsn2ljsFdiBbbcF1B5iTSswXDQTeDM11naHqmRH34dwQ4oObHH6rFqaLghh
         P9jCR/6XTaEMazmqeP1yNccXTtp+bhgJnaptYLvfLEuMDvEr3TIHc/HsOpMrEC9xsAW1
         6eDzQ3OK2XYc9Va0AR05GM8BdeNhCb0zDjEMDqeXfzUGI/c1vAVWQPi4pfm5woCL7ZFv
         l5iLF8bdrLSg8cwn1K2E5jrSIU1lyu801VVDR+RRCOvYoBjqL2Q+Rv9oH9cbue4j17Zi
         sQeZ5obKGrlBE/8q3PkgWyxrDciRFFEhun7/nbRvoetYou16WCEY+8xBY9Nc8SIIikYL
         e4uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796600391; x=1797205191;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vhkFSXBg3GgpQvepNDJMBuRf8NhXV0xRBkRjdJ1kVu0=;
        b=NPx6inGivYHcaw//H6+SmKz7p1dR/c0volXgUpwBMg9Ou4xiLQagyVLoPD6P/p0+zj
         f+pmxgOCBKu/YGBCFKA3rlwQUZC1a4zK6s9URkVux/zpX9rAKNFYJf69rR6aC8IQ+M1E
         TmGKl4ROsvrrxBI46A8UQQloG0fBPm0DqQiXaRBv1WKEaio6Cs4EYSC0/YlK+Lr6PUPe
         Ss4SJQE9aNIw5R731N9yxCVdycX7CvqNZ3lzg5fml5xb+xV6mVal1CLUVyEalvBk4wqC
         eGpSl1hyzSUyhCs1Fw5aN8JYvOM24J0BrTJpZOLnyeGZFbdA+PcnGzzVCgawoOTSj36p
         BixA==
X-Gm-Message-State: APuU4Z/hxGgDJoJxCO7yWd6bldTBYtLbdr6iukF3Z7xqMAmQDxcQqfbG
	S0T4cRESUa2RZ4w18E1ScstJa4g8YTGIdJ1SewhCMFd7wiHoJ0XZT0JgBSJIrpe3M9Q=
X-Gm-Gg: AZFdTZeZETZtJdf2t13RrHeztH7G35yoGGvo/2KIVd6Mw3eklts2ycEozE+UxyNsHOO
	dWWm8hgnZR/aI4QF43rAxWzXw17Z+Rv1DbpsMKdgokOuAMiIDZ7fIqJwc71PT8ytKHL2jOiY8iC
	nN9QItp63AI3xgAW9bI+DXouFRINnXm4dLzTXlnf2pDBUXBg9UN43cHrPj+nwA/yy8E3djM8GEJ
	6XeknQnUiCrWDIP5g5zHMs52xz17c14C/Jx2RkdBq6gdxcUsYIl9y7N5gKMsnPNzrmz0iXpZego
	1r0HqLaHfYLaulyQ1X4aQQBSS5ceA2fjARfIJGgbBARICyigT6YwN706ipAG2S4PkJtfAezgI/R
	svWC7OKONhUYsN50klCvqlYWf9vdK9pGVVrWvQF/Fw6uNaVtf8E+i8RaM0L7K4P3GCtHfvDqk6Y
	eczYOeZudt2Nzguf0CQvLfC/ZrpP3J63pXJaSYlvfgN7O3+oV2a113r8Wu8I5KPQUcnQsgbR9SR
	PS0JPYfSPFS+2l4SKIS6APtJ5O3POs38wQ3hx8XviBSeGFfU8CmT9Y7rntv7BsO/JphtgfIzQ1j
	hm1FkWu5AyPCMZK5E+tnfNw7l1dSIFY1yNw13q2o3+WHn8S+tPMhGwwCE1iYEL/DDOx+6q+joQ=
	=
X-Received: by 2002:a05:600c:1384:b0:4a3:5d64:df91 with SMTP id 5b1f17b1804b1-4bbeb8b930emr186785705e9.18.1796600391044;
        Sun, 06 Dec 2026 15:39:51 -0800 (PST)
Received: from linbit.com (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08a6fsm20390804f8f.56.2026.12.06.15.39.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:39:49 -0800 (PST)
From: =?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Philipp Reisner <philipp.reisner@linbit.com>,
	Lars Ellenberg <lars.ellenberg@linbit.com>,
	=?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Subject: [PATCH v5 01/21] drbd: mark as BROKEN during DRBD 9 rework
Date: Mon,  7 Dec 2026 00:39:21 +0100
Message-ID: <20261206233942.344522-2-christoph.boehmwalder@linbit.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261206233942.344522-1-christoph.boehmwalder@linbit.com>
References: <20261206233942.344522-1-christoph.boehmwalder@linbit.com>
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

