Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796600408;
	b=yMJfoNQ0I31OlFd4ZHTxxin6lxB7LzmfHALAvo9IszvoR8gJR4MOkubWxUYw4igVnEqr
	 O692wrtg3o89dv2lcdYVGMg83hhyn8IsNnd9pkSH/JfBdm4Rwm6jr/yzD7nEP44JonRfY
	 niWkTQW93WI41gOR7uIbztVQrSh1k0HeNWwibJcA4qnX4z7cYQYVKUZnMMFSZpV9s+kIp
	 1Ny0N7jK1Nnc3IVzvGrPOJUhWnXLMcOJVKJs9xtVAl+PjDP+W+/LGpseeK3/9grvOYzil
	 ZvABeb+mqHzCR6Dd5DPUFYcm08McuoulDSBWXjEqYD93jMvAF1w8rvvOdw13sVyEr3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796600408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=RaW8x3wy2dy9KRWxzMBJFya20NKzKWRFujyB0bIcDJk=;
	b=Q/jhM6+hnM9d3ESIYUWgj4IwgeIrMXKLYI6RpHYuvcVXlKWlJyfztmlRZarOelZFDhTF
	 yWBGx1ZM07WF1qTHmDBPQGuCxjaWq37IDruCw4FI53FwmqW7m9FLM6F9j2gNI/UjmuGgA
	 0DexgY9qBNypMu8PkFU7gGQYS/9ptw1FRIlrQOdSqxLxERvWFd75mVcQCL7wmu5ID4tFM
	 suwB+eNmiDeOwJI6M1GpzCH9/fXCVrrm5ttQvu+Z8zuz4aO8moFZAtmeGdAfO9JrFFw40
	 vistrkTn6oQIZ3f+zv3qh1khvhlsOEm3Q6tfPU1LvTPl20yrgN7DXsWx5FdjDfy5uEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=OQygsPWC;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB37E606A32F
	for <drbd-dev@lists.linux.dev>; Sun,  6 Dec 2026 23:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB37E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=OQygsPWC
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso1743284f8f.2
        for <drbd-dev@lists.linux.dev>; Sun, 06 Dec 2026 15:40:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1796600406; x=1797205206; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RaW8x3wy2dy9KRWxzMBJFya20NKzKWRFujyB0bIcDJk=;
        b=OQygsPWCxyKM5Jzb8zIOM4IEgnaFzuCYoawJKEtjnI/krs6vG1Q5j+s31x0jxCL8/A
         QLKl36TjvIqvdYuShb8s7lHLDkmLQEIZlKxMqEQIVnBdM0YHiSXK592gwpAyV/G41POW
         ZVkDvENIgEd0kOqVMbRMvpKJ8NWpqiupd/wQaUopK+wJrOBcH87EXYqsED0gm4kLdBMC
         ys2M5/uYzjLGojPxpLmS2sQQrwup6KUfiSTpg8P4LCJzRjs9Rc8zLoNo4/Vb1EQesBiV
         Qkj10uJIHPuYq8AovMje2hJLpVkKYdjuL7b1FgWF8D+v4ja7VjLgmHRSc9HZyGc9MU65
         RJTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796600406; x=1797205206;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RaW8x3wy2dy9KRWxzMBJFya20NKzKWRFujyB0bIcDJk=;
        b=HFkr+KUYA5MTJxCcSfxYGon9SBp+4qVWhBjZ/eOrspva1ArhzTkPQPvwtCIi15NeJh
         EU03Rka/qIfCFQ5R3zFX7eD674HqL+jCW4qc/cf0CFm8nSIQL9hrL76t12/u4nmdwee/
         uU9pSPzubo8Z8vuhNj/cRM/wIdC+nG3cHnPPct4moFmjXp3X70dwTP638n+VkmAzXQOO
         7ypIzpxe5TJZHr5pm3p+Cee2ToON5+pZSqH64M1GAMxm6q3Wht/2VCYKiMbVlWnW6aco
         58jTItyP9VossQa+25GofmSQNEbb/LfMKebvB0JRpagTBJoaB9t6q83nZzByCFk9H3DT
         yJxQ==
X-Gm-Message-State: AB4q+uHxSqguhrWBubAf6Qv22G/F47xKgqGNqo2df7m8rhfrjLWhARHL
	1uQy5T2fFcr6HxVZXtJIBtyuX+qJMgX23yrvTzqr30/TTGKAjU2wRBegvQdqDytB2KU=
X-Gm-Gg: AZFdTZcRxwj/wTFHVXP+2ZVL9qODB0pP6db1yHeqWaOTewKPBBpBC+yUnnc6qYj/26B
	Z+YughMJde21tN2WFHsJAlNwFKxOQOWzZl0ihAfXscjB4WVTUyBhT9Xr7GWbzMDKU1f0GcoQDSw
	kfrjuIUNQu8KLmz/Lf4pOzTeSKxKUIyFcS2G51eRr2S1EqzmXyi/RpBM1fKxRB85NeOm8e8uh8D
	OTlmldVnjpos+6UC37afc4NhtbSC4GcY3lj59lN6L2PRLEBPdb/Tq3LD/IchXajIxvgBLIkcjME
	QUqe9tltPmHbBM0cQsjPWMBKVYqcpIYEebMclLVwHeP/WoAFJqyz1lFighM3B8/X34LtAACpKuU
	08dNVpoYJucWptAxjTQnKF0iGPpL35KOGKnRHS5P8NMm6I5T8kGYVRdKl8e+GlpVWeyuUmzwygb
	MwIBk2Hk2/jA4nZKBGcEdOcdyr8JXKs/0gEcO8hfl3KM7Om3px58ouRp8JpFBN0xfW7MBCADyJP
	9Y3kYUCwQilduB7dCIfJQXIDaWYyWESkYkexF+E5mNtgkCqypRVhr/Qjd5XrA/hVwee4fDVudpq
	gmZkdRe8y3Kwc3pe58Q1tQS1ub46co3l8ycaaktucQu51wNpKP2S5cl0Xg8mCxvIqfjxkU/1Fw=
	=
X-Received: by 2002:a5d:5888:0:b0:4cf:4a06:5d26 with SMTP id ffacd0b85a97d-4d1ec91ac6fmr17331908f8f.51.1796600406407;
        Sun, 06 Dec 2026 15:40:06 -0800 (PST)
Received: from linbit.com (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08a6fsm20390804f8f.56.2026.12.06.15.40.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:40:04 -0800 (PST)
From: =?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Philipp Reisner <philipp.reisner@linbit.com>,
	Lars Ellenberg <lars.ellenberg@linbit.com>,
	=?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>,
	Chuck Lever <cel@kernel.org>,
	kernel-tls-handshake@lists.linux.dev,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org
Subject: [PATCH v5 06/21] net/handshake: allow the DRBD TCP transport to enable NET_HANDSHAKE
Date: Mon,  7 Dec 2026 00:39:26 +0100
Message-ID: <20261206233942.344522-7-christoph.boehmwalder@linbit.com>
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

NET_HANDSHAKE is available only to the subsystems it lists: the SUNRPC
client and the NVMe/TCP host and target. The DRBD TCP transport uses
the handshake API for TLS-encrypted replication in the same way as
NVMe/TCP: its BLK_DEV_DRBD_TCP_TLS option selects NET_HANDSHAKE.

Add BLK_DEV_DRBD_TCP to the list, as NVME_TCP is there for
NVME_TCP_TLS. Otherwise that select would enable NET_HANDSHAKE with
an unmet dependency.

Signed-off-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
---
 net/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/Kconfig b/net/Kconfig
index 76ab44aa439a..db53f7474b7f 100644
--- a/net/Kconfig
+++ b/net/Kconfig
@@ -92,7 +92,7 @@ source "net/xdp/Kconfig"
 
 config NET_HANDSHAKE
 	bool
-	depends on SUNRPC || NVME_TARGET_TCP || NVME_TCP
+	depends on SUNRPC || NVME_TARGET_TCP || NVME_TCP || BLK_DEV_DRBD_TCP
 	default y
 
 config NET_HANDSHAKE_KUNIT_TEST
-- 
2.56.0

