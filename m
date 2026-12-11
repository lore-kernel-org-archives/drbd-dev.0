Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000419;
	b=i1qDzst0qsVUYK+4VTduQaGD07oItx4fzoDIHSpN0zOiCSV2cEyMJ9lw5ZG5M+PPm/n1
	 Cun8eXl2V7NxcoAt31B7ePHV10LfHWKIcjhrVfVkwdSztD0CuXC0dCYs16E2A5KlXAume
	 6fjjHhNYBwlOdtTPJCFEuOjzALM96CxNQcN5X8QWjrmZCpi01dkNljEDPxZ8vOiSQjbKj
	 ByZHTbFvUVEy6ztM6eWcLKH0OfEuHkUums+qBCfPMkDygVn1u0/Y7detX1Jjvo4as/Jsp
	 m/inyRD7hpd3Dav84heREbL6gzOWoNWbnacRwPLIJkOSEskXVicZVHiFpxhzRf06mig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=95irfEPPn2gZ47x8Z5c0n4gYb7SRbBoOgWXXAWiXZJw=;
	b=M0uTNNPmtkroWPaRH3LWYVcRvkVukzdyDUPjo7j8tT9NdFJTUgI7dlQ6aNtjT7j1Ej8d
	 w68j5KhJ+asVxYMnyH1tO3y9B5TKckv79eFpZaB6J2Ur+jqdpXlO/rKlUgU70zgj4dADW
	 +PXeKz+eaqxKabGSkevVEwyRn9sBrNDx4uE9ntIpQFaFZ3MRjvwMVfvs4+d2t9NPDUnFE
	 0K8nGmEbAScMKPl82OBwvnuQvj93x/oLflHLsw3e/cWw2uEJ23eLtIDPIPYApD72CT48b
	 WkyMU6Bv8dKiCD6Y4kRC27ZQUECr3l7lsxe+iSgOU39dJQvHPptOyiwVuj27S73Nnhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=jd+Mg+do;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E260E606A6B1
	for <drbd-dev@lists.linux.dev>; Fri, 11 Dec 2026 14:46:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E260E606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=jd+Mg+do
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a32576da88so555861f8f.3
        for <drbd-dev@lists.linux.dev>; Fri, 11 Dec 2026 06:46:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1797000417; x=1797605217; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=95irfEPPn2gZ47x8Z5c0n4gYb7SRbBoOgWXXAWiXZJw=;
        b=jd+Mg+do4sgQgA2kmPVTroEZtIhzWaZRBf1NjlUX4f1N61fT9Fchaa3bLiH+LxxgqI
         laHZLmCyNpa89T/xjPDn+CJHHJLTWkaF6s48mFVM5KF5E1e+kDnKQBIk8ncV2T/R0q8K
         TcFYzyMMkrBhByeBKCKpfYBzgfoCz1/gZ0Ahv5PTGfLBUFledJ3eGnhlKlFl/KpVplEv
         6nMer3S7TiFsaET8xc7OACGTGTS35kcHv1jXTFJAgaQiTNvxpvDWtC5TFGb/5yfeBAkE
         imOypiZ5HBjDBHwBoAYDHGRM3x4OOfQHtSMHymf6s21C/ff/U7qrC5cc815b2a0tTfLx
         VTAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000417; x=1797605217;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=95irfEPPn2gZ47x8Z5c0n4gYb7SRbBoOgWXXAWiXZJw=;
        b=NFzXX2U6aCiu5mKE6B8xXKMELSk3FFsN0FlPY6FbkKQ7RKywDaSSuf1+fb5HQCHStK
         ztHobJG96ISFQG5ZoJnumz5uFU+XP72arQeO+/VQD+ooD2WV1a/SpoFLgAL9CW1GvobA
         8qtYJjmVqNtFekhv1DbjVfiIxEfbS0+nYJKKY6hA/Q+beA5X3BBgvFEDuICtyU5D1Ixe
         WBzW2vsvy2DPemtgmQjfinzAjSrywunHc/E2EmSg6sIpbS2ydWFnRH37oAKkVfWP1bg1
         62ScInO+YRh0aP9RR+vt8HiAPsIW4IbSU19nNxl/rkGS2uW2uKoWswSN4/bjY2L5ypCV
         2k9A==
X-Gm-Message-State: AB4q+uGnkRSIvPEHaiVFLTaYPDfftOEyebYeZWCb2niH3q6P1YQWjqNS
	GFEdebVEWazFee6UvRGBt9zyQ4WiZz2UInfiFSmm0kj9Y0Ren6dbBgKxDTXAuUZdiMs=
X-Gm-Gg: AZFdTZeWVQjEI78U81B5MmS2dPfWD4yhKL0+LJj8rX86VqedM5f0ImMDcATSVuv2Oie
	x5G67qeSU5V4BbUjvNVEm3JSOh2E1lejFgBvLATVVU2IjRCwHt3P563LybqKWenXH6b5HwFSSFE
	LYcetOE69T2tJUnUjmF/cqq5PXy8ykAMkcusJdwfRZpkkA8jij0ROj1X+zC0xyFpLMdvJ5Qj66R
	epVnR8RZ6VBqx+3vZ6Q4AdXy7D4jUJAQCxfT/AsLC2GtTjgF4j2hTzk7y9PlK7LCNmsN0HPj7j2
	I0AjuAeMpMNTzTXtX+AcsMHG5ig/6WShnpBSW1Sc38B2rpdU4ZycZCOFZsyKGed8CWy3gN6CyHX
	asq8mt5utInqe5r8ERqVp+zSjOw7cf8+9H1HW5cGs9Iy105wekHDnnSuAiIlbm4Zt8nSkqQv4Z2
	SAeukTm2mW6Kf1si3/3KaoSxwzqyq+BP6Pa0/tZeS3mR1mAmRSAvXLjnpKerr5F7j9Cf9AJ8yyv
	KN0YyncCy5odDFrOP8kXSuRaOVOlWM6I+kROMZuVDt/6GDX/vkS3zX+q0a1J0hoAQVwaV2e+pMI
	g6503kF3umOwOAp/cFJL449IDN4GUHrJqAx0dYpnVTsZnarhwz7Sd5+tQK2ZCtfFkmih9UewyX1
	piIdYD9tcVpBm
X-Received: by 2002:a05:6000:1786:b0:4a8:714:7ad4 with SMTP id ffacd0b85a97d-4e33f5f9620mr5200562f8f.32.1797000417313;
        Fri, 11 Dec 2026 06:46:57 -0800 (PST)
Received: from localhost.localdomain (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b3450sm6391811f8f.12.2026.12.11.06.46.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:46:56 -0800 (PST)
From: =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Date: Fri, 11 Dec 2026 15:46:54 +0100
Subject: [PATCH 4/5] drbd: Fix double put_ldev in receive_SyncParam on
 fifo_alloc failure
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
Message-Id: <20261211-b4-drbd-7-5-1-v1-4-653c98cc796f@linbit.com>
References: <20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com>
In-Reply-To: <20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com>
To: Philipp Reisner <philipp.reisner@linbit.com>, 
 Lars Ellenberg <lars.ellenberg@linbit.com>, 
 =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>, 
 Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Wentao Liang <vulab@iscas.ac.cn>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3

From: Wentao Liang <vulab@iscas.ac.cn>

In receive_SyncParam(), when the fifo_alloc() call for the resync
plan buffer fails, the error path executes put_ldev(device) at line
3790 and then jumps to the disconnect label. The disconnect label
also calls put_ldev(device) when new_disk_conf is non-NULL, which
is always the case by this point (get_ldev succeeded and
new_disk_conf was allocated).

This results in a double put_ldev, causing the ldev reference count
to underflow. All other goto disconnect sites in the same function
correctly rely solely on the disconnect label to perform the single
put_ldev — the fifo_alloc failure path was the only one to
prematurely release the reference.

Remove the spurious put_ldev(device) call before goto disconnect
to fix the double put.

Cc: stable@vger.kernel.org
Signed-off-by: Wentao Liang <vulab@iscas.ac.cn>
Fixes: 813472ced7fa ("drbd: RCU for rs_plan_s")
Reviewed-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
Signed-off-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
---
 drivers/block/drbd/drbd_receiver.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/block/drbd/drbd_receiver.c b/drivers/block/drbd/drbd_receiver.c
index c6185f563dde..ead4ce1b0952 100644
--- a/drivers/block/drbd/drbd_receiver.c
+++ b/drivers/block/drbd/drbd_receiver.c
@@ -3794,7 +3794,6 @@ static int receive_SyncParam(struct drbd_connection *connection, struct packet_i
 				new_plan = fifo_alloc(fifo_size);
 				if (!new_plan) {
 					drbd_err(device, "kmalloc of fifo_buffer failed");
-					put_ldev(device);
 					goto disconnect;
 				}
 			}

-- 
2.56.0

