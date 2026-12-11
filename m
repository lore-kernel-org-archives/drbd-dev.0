Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000415;
	b=4jw0lr1cq4dOwNVbeodVK4Hrlaa/za8zLsOr1hdZ91VLwLUZiQ/DziubJGDdzoRCUO9t
	 j7hUGXr/j8JdWuUgRA1gePutR8re2UK1mrMO5dgbsjthxYdtdw5YsiaX04d0a9U0BtAw1
	 D2g2n322C089Pza3LJ+zcOY/GXTyfA/eLAF8B8EKDxpBX66CshntNXmLhnOGtZDu8BEQ8
	 FrCdB1lxX0qgNIhE2nJm2mMQd0UaFaNYMIFWoIPlG0Jy/9R7LPFITbZok7jQVYMHC3V/Z
	 D/8eguJQDCzuBXLvVi/jBb0GxzCYBJ4x+sqt4m2x3vG3tEueFB/pQW/KvYhw4sAY48w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=JgE1D/0XNzzCdTeMmhJTdduz1S20ysP76PVK2y+Sv7k=;
	b=UG/j6ZxddU8jPuDorNvAm0l+P9BWw5JeAdrUkSlbiSXrOXvd8npbJgoRmxmw5q9VckPO
	 OpNv2mGh/AK83I3pOFCSFDHiAsOwbhmlUEqajgZVilJ4tUkNgs1MekzeBWX7zxZYVNNT0
	 LOVv7wYjB7Zlf9t71NZzokOy91676i9eNxuVH03wLTOibW1HqpNTvV8BsgGfh0+d7r3cx
	 CN5AYqo1nJLw+D84GJjeWynrFmziYQSlcP1M6ZTkbRulRRDdcKgekpqtdhCL8oadNe9TL
	 xnl2Nzlqfrq7FBjzJbD9/hpXEqfTQihb554AmMl66zP8stKAYtcBQZCwEKWp00pOEKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=1k3y1IkB;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E402B606A325
	for <drbd-dev@lists.linux.dev>; Fri, 11 Dec 2026 14:46:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E402B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=1k3y1IkB
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc22955e6cso10723245e9.0
        for <drbd-dev@lists.linux.dev>; Fri, 11 Dec 2026 06:46:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1797000412; x=1797605212; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JgE1D/0XNzzCdTeMmhJTdduz1S20ysP76PVK2y+Sv7k=;
        b=1k3y1IkBptsPzYN8bFiyw9e9DjPX0VeEuK7kiDzwFP6J5d0a5KGipGjiz2EHpB9niX
         zSagGxFFL/zPHwn/b53sHi8jeiv/B6+4/2PXSedHyyIrPjvrr8xZxHdkQKlgLdE1PQdK
         oN4qw6MbIqw3ZtBwbo3AQkkKqnEJW47VK4BxM5fhSxrPw8OfPsl07KYEN5Xp+5LdLVUa
         JuBO0yWVHeqTutvl+fV18+V0qNs50laWcQjmxkUwP9wtPiiwNRda+UGy2gRsJ5W1w4yZ
         EpcVuteCxZ++ItVnN13D44W1tMGbQWBoWttZJOoVsSgElx7NpjkbH2F6eKZUoTVw+YDe
         bGqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000412; x=1797605212;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JgE1D/0XNzzCdTeMmhJTdduz1S20ysP76PVK2y+Sv7k=;
        b=SmJ76N2riCBVNPFiT7nfzYNNH3LbHqomhArTSakELcLawlKRfM2Xma584izK6KkG+b
         NCPMOMaucJtz2DPhcBH19bKkApWc8/i2KiVEal8KpH4EJ63mj/FT0JNKLbOPivGrzKGe
         XdVcGTb38SXpLd8tI+9c1amWO7A8HCLeKrl1qZvLQNN3OhLO9zqOwYsXxQUruQALIVU9
         DFaQp0Ci+/ohgt4/K6kyRnPlWSSFdB9Vybcso009s0tDT39JFMR3pYXZrtQ5VK84xM9Y
         tP83wF3kQUssFFxWQNjx+ienkkBFgRhnfp6rYusvu3DmRVLfqyq9I3OxEHuj8t7WPr1o
         Xikw==
X-Gm-Message-State: APuU4Z8/GqNMLEjX+umNbz+HWlpNpxx6zsvAX5UU4s+1oRliIrvyhaRP
	rTGmH9ddf7lYse8zHcawnrgCAY0QDUMOZ3TqRBQ+PTSbnK+6QDmVxYcTBcCoQ47QCKc=
X-Gm-Gg: AZFdTZcukXCKprs9ndRajp4vbgMNWbvQnK8l20AIJdAsOJHbXviwZl0Y8oMSzqQqAvm
	WEM1Jsx4y730FnPHVNp7PTzEynV5R+vy44qI6N3ckpWoPs2mm50G0DDSDuLSqlzIJuhjANHiPm5
	1tnRTpDH9RBdm6XJmKJSoOu87p/ljrIyiH4VBqjTJ9BnqubhEfHxVhheSjDr90os9D82NRq9El6
	BsPOBpay7eRmbNohAimGiYXCXFg6MBBFrelNwvdhA0r5tQW3+2U2+ssUFjO0OEYdUtg5BZKhrHG
	ZDJ+qVnvxtXWndm8udMcu5y6M8g+SY3bAl929bT17k0hjvWx5lDG680p2n6yBOpFfJr8Kr0Km5c
	dXQkwULd8D0Dmius0ttqVNyL6PZfAOkLERtqKDhnotDzBFH6YOWBlHxBTB5etu50ksoCaxC2WGg
	+KxljZ451zGCO4IVGw1UtS4cTy3pjG70mgXIwmaT4XwhMoXgQrVmSksYy5WDuY2Xj2JPYYe81ew
	3ec0DDikWL8or0y4WCfkmMdTJDYAM3s+P1tkt9qt6Q/G8KdDP1cDkm7cNTLFHSJfihG7y1goV7V
	oN1RDnEq8XQNj4eJCyaMYOelL716MBvbHA1h67hVYdesBR5bHrfey3zu87n16M8KogV032CczdB
	ubloB2QUGAZ5Q
X-Received: by 2002:a05:600c:1da2:b0:4bc:2433:5213 with SMTP id 5b1f17b1804b1-4bc277f0b4dmr62287815e9.0.1797000412307;
        Fri, 11 Dec 2026 06:46:52 -0800 (PST)
Received: from localhost.localdomain (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b3450sm6391811f8f.12.2026.12.11.06.46.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:46:51 -0800 (PST)
From: =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Subject: [PATCH 0/5] DRBD fixes for 7.5
Date: Fri, 11 Dec 2026 15:46:50 +0100
Message-Id: <20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MQQqAIBBA0avIrBtoJC27SrTInGo2FgoRhHdPW
 r7F/y9kTsIZRvVC4luynLGCGgXrscSdUUI16FZb0tSi7zAkH7BHg4QDGeqCtc6tHmpzJd7k+X/
 TXMoHkYsJn18AAAA=
X-Change-ID: 20261210-b4-drbd-7-5-1-81514d6699cb
To: Philipp Reisner <philipp.reisner@linbit.com>, 
 Lars Ellenberg <lars.ellenberg@linbit.com>, 
 =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>, 
 Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Weiming Shi <bestswngs@gmail.com>, 
 stable@vger.kernel.org, co+4618907cccdeffa@bugs.sh, 
 Yehyeong Lee <yhlee@isslab.korea.ac.kr>, Bin Luo <luob87709@gmail.com>, 
 Wentao Liang <vulab@iscas.ac.cn>, Linmao Li <lilinmao@kylinos.cn>
X-Mailer: b4 0.14.3

Hi Jens,

here are some old DRBD fixes from the list that were never reviewed
and/or applied, collected into a single series.
They fix the in-tree (8.4) driver and are based on for-7.5/block.

These will conflict with the DRBD 9 series currently in for-next.
In each case the resolution is to take the for-next version.
The next revision of the DRBD 9 series will be based on a tree
that contains these patches, so the conflicts will go away then.

---
Bin Luo (1):
      drbd: shut down remaining device timers on teardown

Linmao Li (1):
      drbd: reject out-of-range sizes when draining data

Weiming Shi (1):
      drbd: keep discarded packet size unsigned

Wentao Liang (1):
      drbd: Fix double put_ldev in receive_SyncParam on fifo_alloc failure

Yehyeong Lee (1):
      drbd: reject an out-of-range offset when decoding a compressed bitmap

 drivers/block/drbd/drbd_main.c     |  2 ++
 drivers/block/drbd/drbd_nl.c       | 10 ++++++++++
 drivers/block/drbd/drbd_receiver.c | 25 ++++++++++++++++++-------
 3 files changed, 30 insertions(+), 7 deletions(-)
---
base-commit: 107866d58005cc114a17d67e10131c1ca3461479
change-id: 20261210-b4-drbd-7-5-1-81514d6699cb

Best regards,
-- 
Christoph Böhmwalder <christoph.boehmwalder@linbit.com>

