Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796600464;
	b=bj+QH5n2Pndmci6T9R3QlYbC3If46P99dAf2slpHYo+V8sr1SzRmGRcDsUOlSMtNzDel
	 K02aELQaKU3OEUyQGBaH+pUc9PARPYZ0mcfWZI4tEi0+u29sCafMUgXRtp9XswudY7CXI
	 3DcK9QA7gL9CNvHVhYsskt1qvyPwG3iCbu5q6d8z3rJT3bN07Q+v4FlTEFUmdTZqPAmn7
	 sKZkDtrhI+38aEXKlBY3C1099ODZtplMo+9pDj4w8xuyeNRzuOKf49bYzbwOTLoN0EjAA
	 u+FAWDrOaWunwH06cnF3vvGmuoDk2mnZEw4EWP8GQb6938gAHC2qJPe8viXSPMpdW6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796600464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=zW5K52MSqR13vjMOGRw7WSmYMI0ONd2XOyiatd+7KVc=;
	b=Eu6BxPfb81bxIBUxfufm2egiOqTz8W6ZSqPxsy+uMN4ipo4B88KxqEU9sDXEInvZoRwv
	 eK4IZE82Wk+zl9CnRuqmCg2U6tRAmqn5c98/0uFODEmLRWfiX3UajMUecdZAP0qMNVkD0
	 PmpgDV8JV9618i2fXh8U815mXb9Q/+HtdHAT8PafJjT1tb9qIFR2dZ6+gDH49+irCNLlM
	 DR5OZoymDG43AvNvv7hxpv/It0pi3FN+ufa/oJNXOPAOOXMphERUS53SZMC+6FkHtK3ic
	 WRmYlLeB1FEyzPiTJMP6rPj/FesVwe0xTb5SigmXNEGoc2nMqRgDsuDQLfx98jq60kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=ZGQed4w0;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E748E606A683
	for <drbd-dev@lists.linux.dev>; Sun,  6 Dec 2026 23:41:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E748E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=ZGQed4w0
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-492690dd5daso1994686f8f.1
        for <drbd-dev@lists.linux.dev>; Sun, 06 Dec 2026 15:41:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1796600462; x=1797205262; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zW5K52MSqR13vjMOGRw7WSmYMI0ONd2XOyiatd+7KVc=;
        b=ZGQed4w0Np5YTh3YU/dQsYKI3Q3oTezmniPW+nW+VDAEgHWs58bQ6nkSBdaVQWYZRf
         9FlCYds2pTvKm1eyy+SMzt+427io6uRXomADIgDc6xbUvPUgZES5H8qd1fAyCNBdiY6i
         1l0uBuPud0wrWXl2S5Kbn2Sg/YyM0fLpjE/shKb4XWcJV4RhTgbgtjT45fnuuGsR5FA8
         RBOaIzroZtam5SYHTbBzkrtnNbMHhNrNYxrVwHgQmAzDksfsYd+8ed7QeNn+GyQq8bKy
         mXW7LDlh/JpxvYdQJjZIdQx1s769jfs/rRVUbZJMgDCa0j6nDA6qRM9/Q40i4x61MJVk
         Zxdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796600462; x=1797205262;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zW5K52MSqR13vjMOGRw7WSmYMI0ONd2XOyiatd+7KVc=;
        b=c/SBhUKIvDvzppiyumGNpm4+TE+9ixX/9LOo4WVCQqJG8VMAwE0Ay5vENdzT6UN8OV
         IrT4LCXGAkN040gu9+Bu4oqsDwmV4alt2fFimsOsLm3R3a+7KiiFJ2MiLX3XzWAz9ijI
         dMeMN8kBkAX1HocwwApct+paS/RyhDxDBSEZQfFBnDKasHbrA/8NaNwlroUiCVJRWdA+
         EfF+ovjw6LQ7JzOsB5VEGlf+EgjUzNQTP1h+GjEFrjAHYuf0uYs3U8OdXfJAIInWsFc8
         O8JVV8lUFI+kZcUEydDSroU5ypxlStYJJrGFs4rPNDS3RZvLyB0zVJC5Xb6tETgR4BED
         3atg==
X-Gm-Message-State: AB4q+uH8BcV2pKlzW3aWTQ2WlMKermL3jCo/9YI9mvYjsDrSpJbr7h+U
	TMmA3owW3k/XSQEMENnjNpTv9nmdagkDZCYoOsN4fmh3XxH5boq+h/dnF1VecehAaIM=
X-Gm-Gg: AZFdTZfYyua362MdYcg1IoTjo+eQjV2BbNPSBY9laUbYpLnioaSUgNZdAdaPhpgviGT
	RJFoikuZRuHldnMDUA+xZC2MVdBQ4DMPk4J8u6KksnvafbTzJpFt+rW7/GrxMqvmNngonnsiGDg
	bSfZvT0bKQ0TNTNZOwLKLHHns60cXvpvsCOGelZY289uY52Nkmhipump29ERzeAzO0ot3qa0ytF
	8b1xNowq+14H2ba3iGBJqOjF9l8SmNCUxZl5a+xB+JTYHdOx9bs4ncet7chRU8KP1RbUHis0g7F
	p389ve0l0urpcobGPSkObyz8TUd1jzEGxOkQ0DeoiBJ+5cNeaS1dINROHRQMoeCbDcL7e9cgQEP
	dnPmk5zzdhz6bLxynzO/BjoQ3LRAbYw7+Px+bTbxW0uMIQ9iBKMxNk6n5lON/qhVhMTBpAEzAx1
	ZZtniDYgSOnJ2sKQ5OsvCgsK99hzqwCaIJbUaOK0UiNGQZiLMYxTYy88VAV3dB6A+t+W3q42sRY
	l7BGgY+gQJi0MaMSfMjKGtlbbW/ebLFWmOVeszYdiC+PUQEU9vW/8BBXN3fYEMDLMKfvJJ0I3FF
	rrA5/K+LGGYDp0WjEqqdaWj0BkrCNEhFCoQlxPSWMtL3lqcvQX+93nVJziuIriY/DKD/txkUZg=
	=
X-Received: by 2002:a05:6000:d1:b0:4ad:d65:ab13 with SMTP id ffacd0b85a97d-4d1ecced5ccmr13322089f8f.51.1796600462522;
        Sun, 06 Dec 2026 15:41:02 -0800 (PST)
Received: from linbit.com (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08a6fsm20390804f8f.56.2026.12.06.15.40.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:41:01 -0800 (PST)
From: =?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Philipp Reisner <philipp.reisner@linbit.com>,
	Lars Ellenberg <lars.ellenberg@linbit.com>,
	=?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Subject: [PATCH v5 21/21] drbd: remove BROKEN for DRBD
Date: Mon,  7 Dec 2026 00:39:41 +0100
Message-ID: <20261206233942.344522-22-christoph.boehmwalder@linbit.com>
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

Remove the BROKEN dependency now that the DRBD 9 rework is complete
and the driver compiles cleanly again.

Signed-off-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
---
 drivers/block/drbd/Kconfig | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/block/drbd/Kconfig b/drivers/block/drbd/Kconfig
index 713ac6c9f9f1..058a30efd6d0 100644
--- a/drivers/block/drbd/Kconfig
+++ b/drivers/block/drbd/Kconfig
@@ -8,7 +8,6 @@ comment "DRBD disabled because PROC_FS or INET not selected"
 
 config BLK_DEV_DRBD
 	tristate "DRBD Distributed Replicated Block Device support"
-	depends on BROKEN
 	depends on PROC_FS && INET
 	select LRU_CACHE
 	select CRC32
-- 
2.56.0

