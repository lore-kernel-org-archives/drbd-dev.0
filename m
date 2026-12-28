Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798482115;
	b=4vzxjvKpyLw1pj6vF0Vb+bavNxMS/lBRsUZ9K1cgSNyQe1wpAyZxEMU+UCKX8I2P21Yq
	 VYoRibMMCTYD7w2TggAabCrCh0QxibjTWH9i8mzVPUSzvlZbFul1s7NE1+HhR3EQ7tpi5
	 e4xxjsspoPuPvN5KtgW6kvigxB0Pw6fnfoAyG07neduoLmOhJuWt5DfNeN+HblKo6ywC3
	 Glq2oqMyY16bLf127Eww1x+bvmr81bLPX1dPzIgWMXnRUxfcYE+yxzQIHPCFrBS3tXy8M
	 NwfjShhh6EjZV8wsefijGpc+UrOWlkQVWz+dBvezXgkI6QQOrJnejmYEEnfo7Lt4Uqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798482115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=LjXk7MHLMSdLXrvemGq4bSaQTRmlkgCiSSuiLCz3cag=;
	b=BeZDr8VWPtgxrKMfXYDdBKvbLAMyaNxh6P5I9dnmqeb9qNkZkm49Cx+PtSTPBBXMzqQo
	 dULyZkrJqRriXUH9hzNW8ErCMmg+QSo8BEw3+8BmD/xIMqPbM8E5guFbRXy9xnoyEaHp/
	 tpchi83TqwyHBtEtKIqSaP2/AvupS7AULQ0vMqPuIlbfZCtkCR3iB9KfehfeyGclygyNZ
	 7PcC4Ros4ZKQ6U5C0d7lhwAusBfYyfdAo5HU8V7v01E1BK+9x4UMaSao4gQYsa5X/nzJI
	 faqVsCKjRV0hsnyloo19STbm4fnlHrKGphXgtlYIqCk83BYTt3NQM8GAM6UmBHIOrJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b="YeBQid/M";
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 969FE606A682
	for <drbd-dev@lists.linux.dev>; Mon, 28 Dec 2026 18:21:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 969FE606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=YeBQid/M
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so38904825e9.0
        for <drbd-dev@lists.linux.dev>; Mon, 28 Dec 2026 10:21:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798482113; x=1799086913; darn=lists.linux.dev;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LjXk7MHLMSdLXrvemGq4bSaQTRmlkgCiSSuiLCz3cag=;
        b=YeBQid/MokrLsUs0GhzbmCvq/HzWp+zG1VBm+J4BtRw1iJQ1h+iAuhFu2CCB1C82lU
         892LfkDlWzubXTry1C/9901jE7vFp7WOdBMabKpraGpz8dbcRyRtIFvxSqYPvaFIq5di
         ILSQLn3TNkQskNEAqweTCJfDTWukP06RXiNY8THVGRIJyVVXcSKKzScQ/U5k7fmKQ6xl
         KP611mZSyoNZ/aMpuiJmDCtA9g7oCIeAnmpPZVxZ5whE1mpTlqm/icH/hwhYzCzVtAdp
         sagEPnINKrGQr8E8q/vz9Etp4HA3RNz90IdOdn1Gz1+rwFYYVSBeOlc3oqMRBqMdD7zU
         GFVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798482113; x=1799086913;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=LjXk7MHLMSdLXrvemGq4bSaQTRmlkgCiSSuiLCz3cag=;
        b=eOko924GP5RyCnCCHKmQOu22VF8e3cKuBnPDf5pjjnC3RcHOaNV9JlCBGxfhpiEc3h
         C3HGYy+OmCrWusnFuuMspcT5zLxIoRzqiHHTWvmiOrftfZXn4tdBye1vzpTEslJE1Vb0
         bTHMcVMR7vGb0flf9Ji0Sdsbkx50rY8QnW7FTG9GR9QQu9i5nQmv4o2dxy+jkqLjUVOX
         RKCQfBF46foy6HHp6q1q9TFzgCD6/7vcAuPK7bF7OY3rjORg7LALLcmL6cAawApGQakY
         38UDMbTsIjasnL2wbTKcEQ7TeRRz7CorDTNNBM4kIwaK20eQrCpv76z/abNE4oZbp7li
         ECZA==
X-Forwarded-Encrypted: i=1; AL+hErE2lDuJJXeu2LM/H4u9FXtpHHeDRP1Y9+M64KZbFSlvgWWsNvKFyyBV7cQQU80nyBZ4/ugQvfPa+w==@lists.linux.dev
X-Gm-Message-State: AB4q+uGQzOIPH/W6lv+BbNX3qWtCuuq6Rbwp69MLxWFVFvWWi/wRRSf4
	/iEZhws8i4M6kXUcOX0d/mb2zXPCLw0sKjop2mDtG7DKZBdYRcRE4QV++a9oQWYfZIQ=
X-Gm-Gg: AZFdTZdRyn1ss/l7/f+TMM9toxaD0TsjLLXsauVxfDnpVpZ1undudVBzGK+cBmcg25x
	Uvj9kdCzWqF3w29DudUEK2aj7XCjwYEaSOEVWm4DZ7omuIUfWGKa/RFgmc8VFdYSlV6U/VeXfFf
	MOEo70d1AGIxgXhqEaiXWcv23w8Xa7v7OkhoyX+D43d8ZN/+OfPiAhaOARmAyV2g+wF6x2LemC1
	uMie6uKGDXTcqmpJPGgh9R4/zETja38ZH66cwR0VCUfzrLOcaoGtLyCxHdsUI+ERxZJonjjBb2U
	Jj6rfOU50kU//Jz3nzljP3nZp22sRCLg500yjXoKcIVQp1KjAkgH34NsSTxxPTJzCQRE6pYWhMu
	BpZiqwwV21IvHEhDxm7/bLvYsX/tjac75Hkh/HKQEfQvWH2QDy1ErrYqEG9y+RLWkXpEsayyxCv
	/GdYlXrMJA0Heti2ysLzws6HYTMIxesAcvAulzWEZcsQNPy9bvQW37PrCEcf6vlDlz8h9DBxI5U
	j/rwoijpCiVFABJXx53kF40Q4cxjCPNhpFx23URwlm05HtnzkBgvYjpzV2aQzNA66h6o3sQU4kL
	b/Npyz6ZWULCeYno7UyOPwk3OvjOzanvMid4Tsphc8yVGnwgWUDgJZDzSxyHtw7hGSCbL29dKfV
	FevhNQSoD+CGmEnXUJEDar1e3kxI4/9hvxA==
X-Received: by 2002:a05:600c:8718:b0:4bd:ccb8:fade with SMTP id 5b1f17b1804b1-4bdcf8bfb46mr321019565e9.14.1798482112873;
        Mon, 28 Dec 2026 10:21:52 -0800 (PST)
Received: from localhost.localdomain (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm500805315e9.3.2026.12.28.10.21.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 10:21:52 -0800 (PST)
From: =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Date: Mon, 28 Dec 2026 19:21:33 +0100
Subject: [PATCH] drbd: wake the receiver throttled at max-buffers when
 pages are freed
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
Message-Id: <20261228-drbd-max-buffers-wake-v1-1-66d51564f0bc@linbit.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MSQqAMAxA0atI1ga0qFWvIi5am2oQB1IcQLy7x
 eVb/P9AIGEK0CYPCJ0ceFsj8jSBYTLrSMguGlSmqlypGp1Yh4u50R7ekwS8zEzYFLoqrfG11g5
 iuwt5vv9v17/vB9k2wKZnAAAA
X-Change-ID: 20261228-drbd-max-buffers-wake-94765baf877d
To: Jens Axboe <axboe@kernel.dk>
Cc: Philipp Reisner <philipp.reisner@linbit.com>, 
 Lars Ellenberg <lars.ellenberg@linbit.com>, drbd-dev@lists.linux.dev, 
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
X-Mailer: b4 0.14.3

From: Lars Ellenberg <lars.ellenberg@linbit.com>

When a device holds max-buffers pages of received data,
drbd_alloc_pages() sleeps a full 100 ms, even when local writes complete
and free their pages a millisecond later: nothing wakes it. On a
Secondary the receiver thread does the sleep, so replication throughput
is capped at about max-buffers pages per 100 ms, 80 MiB/s with the
default of 2048 and 4 KiB pages.

Fix this by waiting on a wait queue that drbd_free_pages() wakes when
pp_in_use drops below max-buffers. The wait still ends after 100 ms and
then allocates anyway, so max-buffers stays a soft limit.

Do not wait at all for read_for_csum(), which asks for a non-blocking
allocation: return NULL, and the checksum based resync retries later.
Until now it slept in the worker thread, which also sends the
application writes.

Fixes: d5dd409812ec ("drbd: Remove the open-coded page pool")
Cc: stable@vger.kernel.org # 6.17+
Signed-off-by: Lars Ellenberg <lars.ellenberg@linbit.com>
Signed-off-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
---
 drivers/block/drbd/drbd_int.h      |  1 +
 drivers/block/drbd/drbd_main.c     |  1 +
 drivers/block/drbd/drbd_receiver.c | 31 ++++++++++++++-----------------
 3 files changed, 16 insertions(+), 17 deletions(-)

diff --git a/drivers/block/drbd/drbd_int.h b/drivers/block/drbd/drbd_int.h
index 20899a0d7e45..5a8958fdb5b1 100644
--- a/drivers/block/drbd/drbd_int.h
+++ b/drivers/block/drbd/drbd_int.h
@@ -902,6 +902,7 @@ struct drbd_device {
 
 	struct list_head resync_reads;
 	atomic_t pp_in_use;		/* allocated from page pool */
+	wait_queue_head_t pp_wait;	/* pp_in_use dropped below max-buffers */
 	atomic_t pp_in_use_by_net;	/* sendpage()d, still referenced by tcp */
 	wait_queue_head_t ee_wait;
 	struct drbd_md_io md_io;
diff --git a/drivers/block/drbd/drbd_main.c b/drivers/block/drbd/drbd_main.c
index 38026d38aa38..22eca5bc214c 100644
--- a/drivers/block/drbd/drbd_main.c
+++ b/drivers/block/drbd/drbd_main.c
@@ -1974,6 +1974,7 @@ void drbd_init_set_defaults(struct drbd_device *device)
 	init_waitqueue_head(&device->misc_wait);
 	init_waitqueue_head(&device->state_wait);
 	init_waitqueue_head(&device->ee_wait);
+	init_waitqueue_head(&device->pp_wait);
 	init_waitqueue_head(&device->al_wait);
 	init_waitqueue_head(&device->seq_wait);
 
diff --git a/drivers/block/drbd/drbd_receiver.c b/drivers/block/drbd/drbd_receiver.c
index 4869434dc73a..203fda71f03e 100644
--- a/drivers/block/drbd/drbd_receiver.c
+++ b/drivers/block/drbd/drbd_receiver.c
@@ -85,17 +85,14 @@ static struct page *__drbd_alloc_pages(unsigned int number)
 }
 
 /**
- * drbd_alloc_pages() - Returns @number pages, retries forever (or until signalled)
+ * drbd_alloc_pages() - Returns @number pages
  * @peer_device:	DRBD device.
  * @number:		number of pages requested
- * @retry:		whether to retry, if not enough pages are available right now
- *
- * Tries to allocate number pages, first from our own page pool, then from
- * the kernel.
- * Possibly retry until DRBD frees sufficient pages somewhere else.
+ * @may_wait:		whether to wait while at or above max-buffers
  *
  * If this allocation would exceed the max_buffers setting, we throttle
- * allocation (schedule_timeout) to give the system some room to breathe.
+ * allocation: wait until pages are freed, for at most 100 ms, to give the
+ * system some room to breathe. A caller that may not wait gets NULL instead.
  *
  * We do not use max-buffers as hard limit, because it could lead to
  * congestion and further to a distributed deadlock during online-verify or
@@ -105,20 +102,18 @@ static struct page *__drbd_alloc_pages(unsigned int number)
  * Returns a page chain linked via page->private.
  */
 struct page *drbd_alloc_pages(struct drbd_peer_device *peer_device, unsigned int number,
-			      bool retry)
+			      bool may_wait)
 {
 	struct drbd_device *device = peer_device->device;
 	struct page *page;
-	struct net_conf *nc;
-	unsigned int mxb;
 
-	rcu_read_lock();
-	nc = rcu_dereference(peer_device->connection->net_conf);
-	mxb = nc ? nc->max_buffers : 1000000;
-	rcu_read_unlock();
-
-	if (atomic_read(&device->pp_in_use) >= mxb)
-		schedule_timeout_interruptible(HZ / 10);
+	if (may_wait)
+		wait_event_interruptible_timeout(device->pp_wait,
+						 atomic_read(&device->pp_in_use) <
+						 drbd_get_max_buffers(device),
+						 HZ / 10);
+	else if (atomic_read(&device->pp_in_use) >= drbd_get_max_buffers(device))
+		return NULL;
 	page = __drbd_alloc_pages(number);
 
 	if (page)
@@ -149,6 +144,8 @@ static void drbd_free_pages(struct drbd_device *device, struct page *page)
 	i = atomic_sub_return(i, &device->pp_in_use);
 	if (i < 0)
 		drbd_warn(device, "ASSERTION FAILED: pp_in_use: %d < 0\n", i);
+	if (wq_has_sleeper(&device->pp_wait) && i < drbd_get_max_buffers(device))
+		wake_up(&device->pp_wait);
 }
 
 /*

---
base-commit: b4157e095cd34c055d821541deaec9dab2d71209
change-id: 20261228-drbd-max-buffers-wake-94765baf877d

Best regards,
-- 
Christoph Böhmwalder <christoph.boehmwalder@linbit.com>

