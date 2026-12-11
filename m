Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011576;
	b=JcTT4F080j2zaEi5O5DEpl0zr757MHTcK9bGH/wxAp4CsK4v0xirUs+5vEF2LBY1Iedl
	 vwQxMmVRFRGmzlCu6vkcTYoD+9Nqx+uru+BM1q/gdAeHOYa9d30Nm6VmAK1XEYCrekoSh
	 ont8pSMIoaHONiKthNo6vGi9lcdikbG+FKnaJL2rAVcMhvtkZAyv6cyO4pIZs6U5CxcoG
	 XgAyO9gyS4CpcEms1du6R+DLgPjHR6A+ckJD1gropKGVzEQb2u88X97gPX4cVwXS9QDsg
	 BmdfyyLKt8OlcA1uaZm8fyAnXJUgX2IDFviwer3iEtn1A3bW1rsdVPPbVXc0tMX4MqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=BQDrGH13IfVyz6T0vaOx9NO2k+byth4hvjen5eDnJ5o=;
	b=IVv4s9qHHtL2cwmH07gfdOI1Tr19jzLrPyL+Txf2BiSaA1qWj91wIWc9xKv16O23z7/m
	 3sn+nqcFst6YE2k614SEPe0QdNr6O9VHitGdY4xApTTbm4org8SrUQIFiu7GwY45X7Gfu
	 M47G1hBWK7m1eSAVNbbFLYlBvtgJgTM+S1eBzQOVY5ZapdylzbPKbdRwoyoktlIlo5buj
	 gSFNPFoFEOGa8CQqZt7KqL8jF4BiN8Arxe2uTgi0gYxI0guzq9zYRvVGbYARBT16vrZs/
	 OckNf86xDpY/s2xg88vdoVUm9/SI+0fXc3IiXvKENSAiocvvRYG0+nliiNVwcntIHsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=eAtEc01S;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C99CA60A2633
	for <drbd-dev@lists.linux.dev>; Fri, 11 Dec 2026 17:52:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C99CA60A2633
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=eAtEc01S
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so9117735e9.0
        for <drbd-dev@lists.linux.dev>; Fri, 11 Dec 2026 09:52:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1797011573; x=1797616373; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BQDrGH13IfVyz6T0vaOx9NO2k+byth4hvjen5eDnJ5o=;
        b=eAtEc01ScnXpTm3bn8qZbeGe8Z6+HAay4foNp0m1rDJtbz2tPBmqgzfdSIQnIM+7r6
         YrUpAALkFUoFNtvpPPLR4wJUTGVNHtQWmFwod5b9x07LBdJ700vBnubGbZZE+uFgzEse
         NrgK/Reg0TMzIXhJlm3fFPISMM0q9/GkyYWGWLtY2syVpbeojjzvr7/VdTIVxbJJAGAW
         LC4xKrWzWW6PkzmM6cQFhLhG2LS7EQyDg7ageZd3KZrkITPAGquVaEOw7lO93wH8TfQU
         TXga8KjhB5HpOT3aXW7tff8vuft9AGOt1+UWxnyHzsXlg/S+cZqlzQIIO3uyCgmKoDTo
         fWuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011573; x=1797616373;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BQDrGH13IfVyz6T0vaOx9NO2k+byth4hvjen5eDnJ5o=;
        b=BiAwHZQHclfu1dRTUBgwj9amwXtcLKvrgmpc6pguVgUwZrVhLR4Vqu6jkEvC3qO/Lj
         wMR7+3F3/7E43ow2rHS1FyMuyiybT87TSY48eFUY/T4HBARLvMVp9A5+WbyU2tUmry73
         3PWdyJ7YJbRxOQzA1bPsAIKzmrW/NJKYh9+svcCBf4MA3yCfxOyAeaMvdFNrFzA67++Z
         M3vfp/lmRygaYTKizrqn3R3VOJZN5KLu/DJlOSmRp1In5PPT9g4NdRWXfiim8kE7J0W5
         /5JQUKMcn9fEVzhh0DhScupt+ElZpJbXocnr9XUzJKc8MWjZ+XTqBZxoAZ2kjvSIStxX
         UNGw==
X-Gm-Message-State: APuU4Z9/FG6bZXNqJrkvUa+j0fAaaydp91O4RBYPRKfvitW9kMdlTdHG
	ncnlrKhbPzlMrOPvTX5Fc9oOb1zZlnmBZQdYho02wsqP/gcQLg+pdEeJaKEU78VgpSk=
X-Gm-Gg: AZFdTZdcQtzOiqkIJPFdsQRBMwdDPZ5d+EME7kZqZ4fL27TroIUzBpoKPt9CaKC13fj
	WtKwmAZ2+ctekeTevgpA5eBe+FOE9kqkiMwOmYO3rg+hQ0B/9iKoUwtL16GmtG41nzT+qlmnPNz
	3Ma+2a1UPEYEMhi5sMQQ1Wj4xqYGdB6hXXkHikrn9727gmBgBchpNkNdSVQZHukzjfBe9dEEjYM
	5kh7Y97ssnAObZirHsOmlKbZxMDo+GkxzXomjnpvljNzddF01f3ydy3oE8B9qpgSiRqN9vSNBsJ
	eKLJFs7i0CGmlgmdvzBAaGr7omP7wm1kwEKVKCaEMHi/KckdrSMEHTZBh/Y5OGwWd2EJUuAeCIK
	VsyIJOF+8f6ltvMkvcTJKh6M+2em2Di8S90ri1gUni5x+UFl45O1GIL5xBDcvSq/cl/kS3/DKrv
	t7jw/XJFMx+DqWYrBaZx9S+EL4AoZDtmNa3RJH3EdHnR0ZtAU4LoOZWGGiBo23Q5/bIDC66/aro
	rwaKfx35PedlfHVK0D8MyV4lpYxynNJq56cS8p7ytEQ5j8SmMHtZbeulA+rhcpyvDVZ8/fe+35l
	OTgoc50uG67AQp3bHMS77EV1XYwL4WhUFFH/+6Y11ZD12CEfKV9b0H1SYD8Nv4Ic/7LpUwTTH4o
	P6V17ljDHkNKynLqFfS8=
X-Received: by 2002:a05:600c:674f:b0:4bc:1d21:f1cc with SMTP id 5b1f17b1804b1-4bc27a11910mr77198145e9.19.1797011573254;
        Fri, 11 Dec 2026 09:52:53 -0800 (PST)
Received: from linbit.com (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a781f4asm64871345e9.6.2026.12.11.09.52.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:52:52 -0800 (PST)
From: =?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Philipp Reisner <philipp.reisner@linbit.com>,
	Lars Ellenberg <lars.ellenberg@linbit.com>,
	=?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Subject: [PATCH v6 21/21] drbd: remove BROKEN for DRBD
Date: Fri, 11 Dec 2026 18:51:46 +0100
Message-ID: <20261211175147.688458-22-christoph.boehmwalder@linbit.com>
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

Remove the BROKEN dependency now that the DRBD 9 rework is complete
and the driver compiles cleanly again.

Signed-off-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
Link: https://patch.msgid.link/20261206233942.344522-22-christoph.boehmwalder@linbit.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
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

