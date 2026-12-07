Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796629127;
	b=vP7EAzi6/2XBxW471X08dnWR/BwImlcdWsgq4De9kEwxhFoSoQ/BkXw8WKKLEgAqVplv
	 kt300zPqGnWyOn8HSDk98qW5LGzLTTEXxGbFNTdQ0Dw21uAJ0FlFrgQ1K31wBXpw6B6qR
	 L05LRdFC7fQ5bbj6EtUVChB7W7uNoLqV6fNY2I8F4YGTo6/biI75U3oveHLsM4+7+7oDq
	 Xgi7uKohdYypKsqxDgw0fzRX8sK2XF8hOGTQmmgP8YL7nUfLBQCzIzRQolxaiZkQvrVyz
	 Ww8+k9syNsIZqEUuARfyFvZMMe3nGGe3qdQaMJ3o8SY6dowdpEqXA1giX8YcttnBVlA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629127;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=0ZXhnpt/H69/3LaMcNciWVQVzbplFKmuT1aKFldW3Wo=;
	b=1cJV2gEJUbLVTUgvaO1YjSj02eaLgkWwggq3XfrwtZo9ZcZn7TtE1tdKsC+LyYfscWmd
	 BvxU0S2H3ipkXb2Ee8SK1jGvWIFy76nWy07erxfHyVcUkxte8yoJ14c0fmM8DpxOgozK+
	 /dsTcNUOWX67gF78Xk5m4lDm4aqEx1lm07Yfy/IhJAPna27PzjmnvgrTuJ6CIZBqo4uZH
	 MlkUEL67S+gpe3B8vKXndMvEhjDfDMwoIMrdZ8h3o8O5FUqo1f7JVS3AhcvCOJgkqig90
	 9VaYxLTFZFsnWEkfvwFBjUJdhauYqjS3tH0lzAEksNW6/q761YQ/2p+WIMgtuTKkFRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="RXre/OWH";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90BC7606A31D;
	Mon,  7 Dec 2026 07:38:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RXre/OWH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796629127;
	b=GYah00Yb6AQExgeLskcUgtuGd0KMoqLAkC20e75GGEM+GROHOdaZGO8MVJwvPxWSBPr0
	 LhMEdcByzpGmBB4lQBcf8Kw8vvLiddnkujlZTbtXWz+KMc2zHuGolc2+FHBC+7nSIpK86
	 VdzsVgxkxnYFDaLFugy5sBZ544Xo4N2gQrPzbo/PDGGMf6iHh2jmVsGExW1JlP6gpT2oS
	 StiKGlMw9db7Nl/aQC+mQoX/SqFPxZkCvR14kqKldDAuL5EROEYc1KkApsvTvGeaFtCNM
	 rqR0XRJs3/SLEKz9040RUDot1nL+t2vDf3X7hdV+ppVuzSF30k+Qvi8n7yE4eBmig3g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796629127;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=0ZXhnpt/H69/3LaMcNciWVQVzbplFKmuT1aKFldW3Wo=;
	b=Hz8uzPMR0f9mOsdq21JNqQa3VojY5Rig0cHSthII4BQYkxiK/11Ok1Cb/2DMJXMer8WA
	 ChYRrTcWXUfwXaaVpdadFeuGEucHERhKVjtS1Ce88wLPDlRQDK6uUZyej4UkWhVsO7TRb
	 /Yv0TMCB30Y+gBm59Dzf9FgQqnJ0+HaP90RuEkXVoVOFvohTewYn7stBEpwye9E3Qf3yl
	 x67YPEPOmwwIrbhL+6o3JD3R7kODpPj3rVdKcY6E/etqTMKFkWE5pr4cw6FjkH09YNm+Z
	 NVFkaLOuZbigcRV/9KO3TeODIGq4/dmS1c0VxiCVhT26ih1k73hasef3YWKVEzGfvQg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 96A351F00936;
	Mon,  7 Dec 2026 07:38:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796629127;
	bh=0ZXhnpt/H69/3LaMcNciWVQVzbplFKmuT1aKFldW3Wo=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=RXre/OWHGFswhz/1xx0DNWnD4hMiNrx1DcKjZUbaLORXUe9qRnIMoYB9AzfW+5nWS
	 9OG63C7Wi3fyonEow4STv+6JMn7pISo98dFzkD49DeeV1FEGB0WrSrdGGKS+/XvzC1
	 vq/JPFuehPs83uLWbSDjJDM5znHhmsrJFYrHswCbVwxbfHZ1ZZf9IO41XVletWKsdH
	 5TyQtZ21WDzNuddY4GU4Gy6uhZEdXERX3AQLqaxuOmaN9vLqZQdSizbWYlVyU0VL3g
	 yQUrmzs/RZjgWuuBQCrU3lHWtpo/RtctBzEbcjhr8A8QH5XZ421qS0JQBeOnYLoNFG
	 gQWGXfsyyectg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EAB5A50B66;
	Mon,  7 Dec 2026 07:38:45 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: philipp.reisner@linbit.com, lars.ellenberg@linbit.com, 
 christoph.boehmwalder@linbit.com, axboe@kernel.dk
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH] drbd: shut down remaining device timers on teardown
Date: Mon, 07 Dec 2026 15:38:45 +0800
Message-ID: <20261207073845.508-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: drbd-dev@lists.linux.dev
List-Id: <drbd-dev.lists.linux.dev>
List-Post: <mailto:drbd-dev@lists.linux.dev>
List-Help: <mailto:drbd-dev+help@lists.linux.dev>
List-Subscribe: <mailto:drbd-dev+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:drbd-dev+unsubscribe@lists.linux.dev>
List-Owner: <mailto:drbd-dev+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796629125; l=3860;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=26ZKLj6qQ3sfZNnqYzsLGd/ECm1FP3HOl2CNeGJmpTA=;
 b=R3Ps7+lSZ94/bzhOOK6y+tsHZs+kxRGBxQvozoLKylYV4YHymTeIHwQTkQRDEfQNBNFz91GWu
 kZ83a8FtD3oBqpE8XHBIRrlL8kE+FcqGTIy3czwamaVHO3KHv1x5ClQ
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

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
---
 drivers/block/drbd/drbd_main.c |  2 ++
 drivers/block/drbd/drbd_nl.c   | 10 ++++++++++
 2 files changed, 12 insertions(+)

diff --git a/drivers/block/drbd/drbd_main.c b/drivers/block/drbd/drbd_main.c
index 111111111111..222222222222 100644
--- a/drivers/block/drbd/drbd_main.c
+++ b/drivers/block/drbd/drbd_main.c
@@ -2163,6 +2163,8 @@ void drbd_destroy_device(struct kref *kref)
 
 	timer_shutdown_sync(&device->request_timer);
 	timer_shutdown_sync(&device->start_resync_timer);
+	timer_shutdown_sync(&device->resync_timer);
+	timer_shutdown_sync(&device->md_sync_timer);
 
 	/* paranoia asserts */
 	D_ASSERT(device, device->open_cnt == 0);
diff --git a/drivers/block/drbd/drbd_nl.c b/drivers/block/drbd/drbd_nl.c
index 333333333333..444444444444 100644
--- a/drivers/block/drbd/drbd_nl.c
+++ b/drivers/block/drbd/drbd_nl.c
@@ -4486,6 +4486,16 @@ static enum drbd_ret_code adm_del_minor(struct drbd_device *device)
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
2.43.0


