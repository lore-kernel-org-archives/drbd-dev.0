Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000418;
	b=nAd7pcf3e/UfGimpyFySiJpYW34gNwCDtFT3blE7i/pNRGQsktmDDY2lsYSHpw9Mq3sm
	 ivZ7tOC1FxzKh172dTCtMCOatEon9pVZ49Um49TL8VTrCWWYNy4uMdrtzZyUS43ldneiO
	 +28X2cwHSeQ11e5ksJL5UvI8pa3kc9rgp4B6QRODggAbm2T0HsMtxthz1G2y4v59uaJwq
	 UIpc1WBmKPYzStWHRdW5zd6iPdvBlLZOf0+z89qQkZT3kEDMOn6zZ2zxunsr/zL+KSPor
	 mGxEtNQA6uKyPY4clhu8VCWbOFGep/fBzgTLHXdY7RXTvdfbNhUCNSlyHAeAlCRaWAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=OHM+/Oe1MbfDmW+Qvmugr/cnt7B5eiJrbcIBLum2vZw=;
	b=T48ZA/v/r+iRGlpk+IHn2rSNc92gPbCmXlE7FAOhVFMdEWGB2XrMyKBQR5lxNVwFz2Uy
	 L23GMiPbfSAC1PsqyikKPUkO9p8ZO1/SbXgB1YiWFd5a3mFOVY2e9Pq7dVvQ5o9kjcETs
	 msvVBK2v+WiJsed1Iv8iAdXVgeRxmXEKW50TEs3Sjhgqx8s7vyNWKb0qUicF/2IC0Tnqi
	 NTyZB2bqrBPhKq0JPk4GIiVEsbUk496Fz+bqppKbdCMWIkfETRN10EPDyEpMZ+EnJsjMz
	 Cp+RUatRiHFG97qHVPRlQegIDaYxAA8GUX512BJdw7/x3ZEg0CDr9kdOXpAtDYXdUAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=BD51eUXo;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB722606A6A2
	for <drbd-dev@lists.linux.dev>; Fri, 11 Dec 2026 14:46:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB722606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=BD51eUXo
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-49412eb1474so570002f8f.3
        for <drbd-dev@lists.linux.dev>; Fri, 11 Dec 2026 06:46:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1797000416; x=1797605216; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OHM+/Oe1MbfDmW+Qvmugr/cnt7B5eiJrbcIBLum2vZw=;
        b=BD51eUXoudMnAHMnyx+4g8PIr54Hqdclnr2F/qZAhN1x/Wr+DBOqh9aEN1ceZf3dfP
         ecdVLDcOlsQz6ecBRRzeQuHaeYIlfLMzzcIiOBoBWbPRzcaEYuxImBDSVnatIoIozRnE
         X9zpuA9NqH9rm6Z9zgkYpGKB4o+zvQvXyDNh3gX3DthNhfRYvqVyzIZmBE1DaaV8FU7G
         lyTyYIOTc/AwkZkUbSrJ/fqMos7EVCgWHlD0oGjLtJ27P8GYC4m+3g/2lLmOxOVfLf9C
         8njrRsJpDlxLTRAyAE72nZg91W2X8aWZHUj7TPJTMHkZ/yiWQhIQphkGQYgaHwEsIOqg
         UaCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000416; x=1797605216;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OHM+/Oe1MbfDmW+Qvmugr/cnt7B5eiJrbcIBLum2vZw=;
        b=f7I29LZ+slbb38chThMyZ6eaXrmIl1qzt8InGK0CS38GQ2V7YJVHflbfkR1VQZ17C9
         LQljc+fVXFkKz+rxKegmPdZkLSP4OZdTW5z8aF3WryGyRXKAlwepwCpadMiStH1K92y8
         /1B0WsqAuQ6zx8O8EcOIMjUSFe7wnnRgFk6VybQhDI+1TvLJO08WK8scFrfBMN60W9ci
         amWqhLQJOev7e3T99trHTI39al+cukoOULGC0gcUaTgCUFNCwdZTgb9IXxmhZ2e6pIb/
         KPPZSqDV2WHFuCrjq96j6Wc7ilWUv47g67mIl5LkPidoTZ+ulFHyxHDkKY24xXeh8m8/
         lddw==
X-Gm-Message-State: AB4q+uGWISVN0QH1qerCeUI17pW5EFvbi6qAmQ+D6YiWNdrdgPF8UQBR
	J614QW9j4488uGzHZqEfOWc5cXB1gXwHBz/LE4OshJyf3Zw8n2iTYha8a/BIS9fMQPYVlzXaknu
	H9Mu25Zg=
X-Gm-Gg: AZFdTZeSfRveDKJPVvBEo6ixcmYd0feZ3ANFlZyAaL0ANhJTcu8N9W5stozKlRyRbhJ
	ODZ8tz2p1iRAjkTbPIDplGvrjK4QQFzBB4nV3fkayfE4NnyopNGjT9UKgiB5dXZtHxLaEfN0AT9
	Wwrzcn8ngnwqsZfBsGrkQ/nOoKtkiGHTRkYDiBL5t6FBfX2/PZjQJhjpR1/snFMsVqGJjAzUu4+
	6q5MMj4FPQ9/8Ur1X/VcXIfCfA0Nk+lbXtYgBlfBrVU/WjVvcpzl+5qT3cyKgVBEbKUOQDdx6Ek
	5o3T853LmFbVTwlPnHUn5eEKk+eB3My1B898bV4gyM6s3ZtxiTcLqpwVA5kAeS3NYOts9T6Sa4o
	8QlfcYL8aPTwCTwzl6PVOHLjA/pPX7PpVzxi7Hxz5P6XWnJ2VEHoZstSlh5EiY+9ltOPDha0xEY
	hBKTnx5R4LcVNhNTnWANBUtC3sePmZF0/ah35Xx+vQswaB+Q4Hp+PRK2LBsVEXAK8em4z63SYZo
	XjUVPIF+EWT6MXP1NjK3aEA3347DpyzA3cRjWu5szYt4KFcU266oiO0u0oiHKp7ComxYRLhnyMJ
	t24uzKJN6HKs680YbfsHFNNuOSVKWcPZP+lscKcEfvFHgVnfe68IousGwaqoPCsA6Pn5AdIVnmN
	/q7yz8aBXF9PJ
X-Received: by 2002:a05:6000:2505:b0:4a6:7781:b064 with SMTP id ffacd0b85a97d-4e33ef3d94emr5110363f8f.31.1797000416274;
        Fri, 11 Dec 2026 06:46:56 -0800 (PST)
Received: from localhost.localdomain (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b3450sm6391811f8f.12.2026.12.11.06.46.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:46:55 -0800 (PST)
From: =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Date: Fri, 11 Dec 2026 15:46:53 +0100
Subject: [PATCH 3/5] drbd: shut down remaining device timers on teardown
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
Message-Id: <20261211-b4-drbd-7-5-1-v1-3-653c98cc796f@linbit.com>
References: <20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com>
In-Reply-To: <20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com>
To: Philipp Reisner <philipp.reisner@linbit.com>, 
 Lars Ellenberg <lars.ellenberg@linbit.com>, 
 =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>, 
 Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Bin Luo <luob87709@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3

From: Bin Luo <luob87709@gmail.com>

drbd_init_set_defaults() initializes four timers on struct drbd_device:
resync_timer, md_sync_timer, start_resync_timer, and request_timer.
However, drbd_destroy_device() only calls timer_shutdown_sync() on
request_timer and start_resync_timer, leaving resync_timer and
md_sync_timer unhandled:

1. resync_timer is armed for SLEEP_TIME (HZ / 10) in make_resync_request()
   and make_ov_request() (and for jiffies in after_state_ch() and
   drbd_start_resync()), and is only deleted in drbd_disconnected().
   Because adm_del_minor() allows deleting a diskless secondary minor
   while the connection is still active, resync_timer can still be
   pending or running when the device is torn down.

   Worse, resync_timer_fn() queues the embedded &device->resync_work
   directly onto connection->sender_work without holding device->kref.
   Even if resync_timer were shut down only in drbd_destroy_device(),
   the timer could fire after adm_del_minor()'s drbd_flush_workqueue()
   and before drbd_destroy_device(), leaving &device->resync_work
   linked on connection->sender_work after kfree(device).

2. md_sync_timer is armed for 5 * HZ in drbd_md_mark_dirty(), and
   drbd_md_sync() / drbd_determine_dev_size() only call non-synchronous
   timer_delete(&device->md_sync_timer), so it can also remain active
   or running when drbd_destroy_device() frees the device.

Shut down all four device timers in adm_del_minor() before flushing
connection->sender_work (once the device is committed to deletion), and
also shut down resync_timer and md_sync_timer in drbd_destroy_device()
to cover direct destruction paths such as module cleanup.

Tested in QEMU KVM with KASAN, LOCKDEP, and DEBUG_OBJECTS_TIMERS
enabled using a loopback DRBD pair (two loop-backed resources connected
over 127.0.0.1): 5 cycles of Primary/Secondary replicated I/O data
verification + Online Verify + DRBD_ADM_DOWN, and 15 cycles of live
DRBD_ADM_DETACH + DRBD_ADM_DEL_MINOR while connected during active
VerifyS / SyncTarget transitions, all completing with zero KASAN,
ODEBUG, or Lockdep warnings.

Fixes: b411b3637fa7 ("The DRBD driver")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo <luob87709@gmail.com>
Signed-off-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
---
 drivers/block/drbd/drbd_main.c |  2 ++
 drivers/block/drbd/drbd_nl.c   | 10 ++++++++++
 2 files changed, 12 insertions(+)

diff --git a/drivers/block/drbd/drbd_main.c b/drivers/block/drbd/drbd_main.c
index fd83fc492a79..38026d38aa38 100644
--- a/drivers/block/drbd/drbd_main.c
+++ b/drivers/block/drbd/drbd_main.c
@@ -2155,6 +2155,8 @@ void drbd_destroy_device(struct kref *kref)
 
 	timer_shutdown_sync(&device->request_timer);
 	timer_shutdown_sync(&device->start_resync_timer);
+	timer_shutdown_sync(&device->resync_timer);
+	timer_shutdown_sync(&device->md_sync_timer);
 
 	/* paranoia asserts */
 	D_ASSERT(device, device->open_cnt == 0);
diff --git a/drivers/block/drbd/drbd_nl.c b/drivers/block/drbd/drbd_nl.c
index 5c8a3ab326d7..c0eae7e913d4 100644
--- a/drivers/block/drbd/drbd_nl.c
+++ b/drivers/block/drbd/drbd_nl.c
@@ -4483,6 +4483,16 @@ static enum drbd_ret_code adm_del_minor(struct drbd_device *device)
 		_drbd_request_state(device, NS(conn, C_WF_REPORT_PARAMS),
 				    CS_VERBOSE + CS_WAIT_COMPLETE);
 
+		/*
+		 * Stop all device timers before flushing sender_work so a
+		 * firing timer (notably resync_timer) cannot queue device
+		 * work onto connection->sender_work after the flush.
+		 */
+		timer_shutdown_sync(&device->request_timer);
+		timer_shutdown_sync(&device->start_resync_timer);
+		timer_shutdown_sync(&device->resync_timer);
+		timer_shutdown_sync(&device->md_sync_timer);
+
 		/* If the state engine hasn't stopped the sender thread yet, we
 		 * need to flush the sender work queue before generating the
 		 * DESTROY events here. */

-- 
2.56.0

