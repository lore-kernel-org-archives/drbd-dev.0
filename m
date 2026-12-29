Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798508263;
	b=CcQws+3SaKlhW6Uj58SYqcvet+mfLGvZKMhQBXSexiJB0TQ/dcoZ4E2c+BNfjvWiW16t
	 +oK9QAL6dkhJ2WvRoJhsXWoMtv2avR0pR4n+5mwQbh0J7K/aP+0DCDFMnK1NgqECvPYnQ
	 RZfMt8UKldA56O7ruqj6HnfkXkDyeYtO264R3zT1M8KkeP8p5jpXP5YVzNWeAd7E7yA8u
	 14lmVvkO6a0hbHNr2723vkXyL4IxfMNRcQ6sfT9bWEoFtXObFeGycVDuCV80m8/4iH4n1
	 7+Mig1QJP1xIQTIQwNaTKfU6Rh975EIH6BpaSMYxX136F/Za4a3lO3+lLun3r3hL7kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798508263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:To:Message-ID:From:
	 Date:Subject;
	bh=RWvSZzS79CovZA/d2e9XW9lauzNXGZX8bfGPgQkvSNU=;
	b=Fj/cjIQ2wu+nK8R74pvgs33mjY5uSn6OUespksqO3NBRisJ89cYHveBZBlqATqG/VKgx
	 IbRuMJIawqGBdr03K8kfWqLQy/9NmUP2GLiaa/bNELAp0TPiZJ6hUIj8r8fpRK4e0VUXk
	 v7Sbvihn917qI/bH4vYApq0Vb7BJJ7JSgWM3uZnA6AGj7VlR80QjyRTnivITEjNEPepAO
	 vvokEZGSTDox4qxvdg37PD5X4Zy4GM+c5mWAyoMoRrs3f+36b6it6encgRdUsrSXumR3C
	 KV6HJD4tmt6Ar/Din3pSqbMlM5is+WxAMFkJ7AnhSqhVEJ+yVfNGzMkfAhvsFIL3FzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=idkmanager.com;
	spf=pass smtp.mailfrom=idkmanager.com;
	dkim=pass header.d=idkmanager.com header.i=@idkmanager.com header.a=rsa-sha256 header.s=google header.b=Hn4PGwpW;
	arc=none smtp.remote-ip=209.85.221.170
Received: from mail-vk1-f170.google.com (mail-vk1-f170.google.com [209.85.221.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89626606A31F
	for <drbd-dev@lists.linux.dev>; Tue, 29 Dec 2026 01:37:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89626606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=idkmanager.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=idkmanager.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=idkmanager.com header.i=@idkmanager.com header.a=rsa-sha256 header.s=google header.b=Hn4PGwpW
Received: by mail-vk1-f170.google.com with SMTP id 71dfb90a1353d-5f1cecbcc5dso1757693e0c.0
        for <drbd-dev@lists.linux.dev>; Mon, 28 Dec 2026 17:37:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=idkmanager.com; s=google; t=1798508261; x=1799113061; darn=lists.linux.dev;
        h=subject:date:from:message-id:to:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RWvSZzS79CovZA/d2e9XW9lauzNXGZX8bfGPgQkvSNU=;
        b=Hn4PGwpWrg6zXciMiIM8CF2Hov6Hsyrav5mO31iIUCw6a8RGSA2Z4/51odDiaEt9FV
         Pm89cBuj4AdIa5Y9MAzFOpQOdE5Rfzo6C3dPMQaIYwc71aj1TqLqBcDaGi5F0TLafVj8
         y64TayFfVXuqJvWHgwbl9gsIeR34aH6Q87dqy39ZIB2DdyNTJ3eLstMQ61ZH+8NavYv9
         OMOU1EoqAZ9dLmIHV5NMitowOu9a4hI2/Q8rQl7UsP5iAPRcDTtkEfZiF5D2c8RcPSX/
         O6zabxYv1CTfhLmvEKrI2xInR06GWsM0Rq1KRIlNjBpHgi9wWQpvCei4XqjeRiY4qhPV
         3KiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798508261; x=1799113061;
        h=subject:date:from:message-id:to:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=RWvSZzS79CovZA/d2e9XW9lauzNXGZX8bfGPgQkvSNU=;
        b=nSWHo/uPRdPZ1fJdA8WV5P5eAoG/kxyZ3P++RoKVgYUL5Cw9slCxNgN3GGAuLpxPp3
         wiS9ydi2pmG3QxZ/UmNxyhce36fqs3MYkfZo1N47juzy9jqBzI+W3mqXMuLjBUyuh0y3
         J9MdGy20BDFVf1GEtXOk5xeNkkST5MkZD1WZLk0caEHRKItsUj8JgfR549mBZkjQVsFv
         BZq69O5XoRcha4XYRnGX9BJ4RBsoliIE1hfL7z01dD9oiYrbpA9HNCoj6MShDE+Aovwc
         oP36+cajLwIE7qF5Z5UurObnL000XjK/rQdSkauE2HcntSyjXJ1TIOHL5yPw5acamcy0
         7NGw==
X-Gm-Message-State: AB4q+uHccW43whZpu6/+gxEN3cb6CNpprqpwNDbXdCV+CJ/sHDsAmyMl
	40Gd23R3gN5dZyw7jp6MCCPDAwP4ShG6qw745nOWgAOBSouwaHJwpfrDtNUOgEq7qp1Fy4o1MXf
	kUZIsenE=
X-Gm-Gg: AZFdTZeZSayUGv5RatXhFaNNvxETvfs+woIFojux7HYTWx9fwjC9L/utIYzXhfFllK+
	BUgxV7smge34xxefZlUERStZ5H+bomxlmAR5TYUwvjF4awai+h1N0n9qtlnFGosJlq8fZcdB8RE
	t8rdt6VpSIInLxaByA+zGJ9UGVPXqVP4lx/3CjMLotqNZOUuFbhp8X5Dnpoy0OyYHZPr1U51zMq
	aa8r8ArmWEpfspT2kACouuetm7fn+qyLxIRGd05hfCC0Tn0kefbMNsRbCdDt/7ocB9hWGauEJbw
	RBeY8Co7UQ1HcfD1owYxWvYQvVQgxwpDtQuakD+qf+D5Z+RpZ8XwDON2i1BdF+mkpkUNBu42+oM
	Y5bYErosoQWT/8tDQB3kyo03B79zMTKS0ivSOugJm4PDyEso9B956tq+8LAZ+6BMH9aCkrcC7Fy
	XS1oav3SO5R9gtthQPuHkPdOyaaP+r8UR5syhPpXcYTKZ4Lcj/wBAxg0bohTm8FfQPqtXeLSTis
	P+HPfz5FtAs3v1uInd/KU1FnaXrOr5KTDIOy/UdAT4HB+1rxbyMuoLMAtzv6VZcpOA/VzJgCoO9
	ceFbM0TTQElartA5VRFt8zKfWOTBvoJ0KosOeNl7J2nXiBaFXKbHnLc48e252M1nJbSIVPz1KlG
	OWt9E88pr+fe6lySd56LShrJdiIiguw==
X-Received: by 2002:a05:6122:20a0:b0:5f0:4c45:7a07 with SMTP id 71dfb90a1353d-5f1f4bd4c45mr4883676e0c.10.1798508261084;
        Mon, 28 Dec 2026 17:37:41 -0800 (PST)
Received: from [190.160.10.70] (ip-59-153-47-212.alfanet.net.ec. [59.153.47.212])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d903bd71sm8394556e0c.12.2026.12.28.17.37.40
        for <drbd-dev@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:37:40 -0800 (PST)
To: drbd-dev@lists.linux.dev
Message-ID: <179850825946.59768.8722890914397784973@idkmanager.com>
From: Alfonso Kuen <gerencia@idkmanager.com>
Date: Mon, 28 Dec 2026 20:37:38 -0500
Subject: [PATCH] drbd: wait for our own UUIDs before the connect handshake
X-Mailing-List: drbd-dev@lists.linux.dev
List-Id: <drbd-dev.lists.linux.dev>
List-Post: <mailto:drbd-dev@lists.linux.dev>
List-Help: <mailto:drbd-dev+help@lists.linux.dev>
List-Subscribe: <mailto:drbd-dev+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:drbd-dev+unsubscribe@lists.linux.dev>
List-Owner: <mailto:drbd-dev+owner@lists.linux.dev>
Precedence: list

The initiator of a connect sends P_TWOPC_PREPARE to the target, and only
then its own initial packets, in conn_connect2(). The target sends its
own initial packets as soon as it gets the prepare. If they are faster,
receive_uuids110() of the initiator runs before drbd_send_uuids() has
filled comm_bitmap_uuid, comm_bm_set and comm_uuid_flags. They are still
those of the previous connection. drbd_uuid_detect_finished_resyncs()
uses them there. Later drbd_uuid_compare() may notice it, but only prints
"Initial UUIDs and state not sent yet. Not verifying".

If the previous connect had a bitmap to send, both nodes have the same
current UUID now, and the target has no bitmap UUID for the initiator,
the initiator concludes "Missed end of resync as sync-source" and goes to
L_WF_BITMAP_S. The target got the current values, decides for no resync,
and becomes L_ESTABLISHED and D_UP_TO_DATE. We have seen the two nodes
stay like that for 40 minutes.

If the initiator is Primary, it does not replicate in L_WF_BITMAP_S, it
only marks blocks out of sync. If it dies then, the target can be
promoted with old data. If the initiator comes back before that, with
protocol C it becomes the sync target (SYNC_TARGET_IF_BOTH_FAILED), and
its newer data are overwritten. We have seen both.

Let receive_uuids110() wait until the initial packets of this connection
have been sent. If that does not happen within the two-phase-commit
timeout, or the connection is lost meanwhile, fail it. If the two-phase
commit is aborted there is nothing to wait for; wake up state_wait when
it is over. Also forget RS_SOURCE_MISSED_END and RS_PEER_MISSED_END of an
earlier connect that did not get to its end.

This was seen once in some hundreds of failover tests with 84 resources.
With a kprobe that delays drbd_send_uuids() by 100 ms, 20 of 252
connects ended like that before this change, and none of 840 after it.

Closes: https://github.com/LINBIT/drbd/issues/186

Signed-off-by: Alfonso Kuen <gerencia@idkmanager.com>
---
Tested on a1617ef6ba5e (the drbd-9.2 branch of 20 December, kernel 7.0.14,
TCP) with this change on top. It applies to the current tip, 037c63620,
without changes; I have not run it there. The module with the kprobe and
the scripts are available if they help.

 drbd/drbd_int.h      |  1 +
 drbd/drbd_receiver.c | 50 ++++++++++++++++++++++++++++++++++++++++++++
 drbd/drbd_state.c    |  3 +++
 3 files changed, 54 insertions(+)

diff --git a/drbd/drbd_int.h b/drbd/drbd_int.h
index ec3a757..fcb2d32 100644
--- a/drbd/drbd_int.h
+++ b/drbd/drbd_int.h
@@ -788,6 +788,7 @@ enum peer_device_flag {
 				 * peer announced as well
 				 */
 	INITIAL_STATE_SENT,
+	INITIAL_P_STATE_SENT,	/* ... and the P_STATE after the UUIDs as well */
 	INITIAL_STATE_RECEIVED,
 	RECONCILIATION_RESYNC,
 	RECONCILE_UNSTABLE_TARGET, /* WFBitMapT by the after-unstable reconcile of
diff --git a/drbd/drbd_receiver.c b/drbd/drbd_receiver.c
index 4365a77..9d4a632 100644
--- a/drbd/drbd_receiver.c
+++ b/drbd/drbd_receiver.c
@@ -723,6 +723,12 @@ int drbd_connected(struct drbd_peer_device *peer_device)
 		set_bit(INITIAL_STATE_SENT, peer_device->flags);
 		err = drbd_send_current_state(peer_device);
 	}
+	if (!err) {
+		/* Pairs with smp_rmb() in wait_initial_packets_sent() */
+		smp_mb__before_atomic();
+		set_bit(INITIAL_P_STATE_SENT, peer_device->flags);
+		wake_up_all(&device->resource->state_wait);
+	}
 
 	clear_bit(USE_DEGR_WFC_T, peer_device->flags);
 	clear_bit(RESIZE_PENDING, peer_device->flags);
@@ -8898,6 +8904,42 @@ static int receive_uuids(struct drbd_connection *connection, struct packet_info
 	return __receive_uuids(peer_device, previous_uuid, 0);
 }
 
+static bool initial_packets_sent(struct drbd_peer_device *peer_device)
+{
+	struct drbd_connection *connection = peer_device->connection;
+
+	return test_bit(INITIAL_P_STATE_SENT, peer_device->flags) ||
+		connection->cstate[NOW] != C_CONNECTING ||
+		!drbd_twopc_between_peer_and_me(connection);
+}
+
+/*
+ * The initiator of a connect sends P_TWOPC_PREPARE first, and only then its own
+ * initial packets, in conn_connect2(). The target sends its own as soon as it
+ * gets the prepare, so they can be here before the other thread has sent ours.
+ * What follows compares what both nodes have sent; until then comm_bitmap_uuid,
+ * comm_bm_set, comm_uuid_flags and comm_state are those of the previous
+ * connection, and the two nodes would come to different conclusions.
+ */
+static int wait_initial_packets_sent(struct drbd_peer_device *peer_device)
+{
+	struct drbd_connection *connection = peer_device->connection;
+	struct drbd_resource *resource = connection->resource;
+
+	wait_event_interruptible_timeout(resource->state_wait,
+					 initial_packets_sent(peer_device),
+					 twopc_timeout(resource));
+	if (!initial_packets_sent(peer_device)) {
+		drbd_err(peer_device, "Initial UUIDs and state not sent, no handshake\n");
+		return -EIO;
+	}
+	if (connection->cstate[NOW] < C_CONNECTING)
+		return -EIO;
+	/* Pairs with smp_mb__before_atomic() in drbd_connected() */
+	smp_rmb();
+	return 0;
+}
+
 static int receive_uuids110(struct drbd_connection *connection, struct packet_info *pi)
 {
 	struct drbd_peer_device *peer_device;
@@ -8938,6 +8980,10 @@ static int receive_uuids110(struct drbd_connection *connection, struct packet_in
 			return err;
 	}
 
+	err = wait_initial_packets_sent(peer_device);
+	if (err)
+		return err;
+
 	if (get_ldev(device)) {
 		peer_md = device->ldev->md.peers;
 		spin_lock_irq(&device->ldev->md.uuid_lock);
@@ -9713,7 +9759,11 @@ static void handle_neighbor_demotion(struct drbd_connection *connection,
 static void peer_device_init_connect_state(struct drbd_peer_device *peer_device)
 {
 	clear_bit(INITIAL_STATE_SENT, peer_device->flags);
+	clear_bit(INITIAL_P_STATE_SENT, peer_device->flags);
 	clear_bit(INITIAL_STATE_RECEIVED, peer_device->flags);
+	/* What an earlier connect that did not get to its end has found */
+	clear_bit(RS_SOURCE_MISSED_END, peer_device->flags);
+	clear_bit(RS_PEER_MISSED_END, peer_device->flags);
 	peer_device->last_repl_state = L_OFF;
 	clear_bit(HAVE_SIZES, peer_device->flags);
 	clear_bit(UUIDS_RECEIVED, peer_device->flags);
diff --git a/drbd/drbd_state.c b/drbd/drbd_state.c
index 0f168f9..0c6984a 100644
--- a/drbd/drbd_state.c
+++ b/drbd/drbd_state.c
@@ -1174,6 +1174,8 @@ void __clear_remote_state_change(struct drbd_resource *resource)
 		drbd_check_all_resync_done(resource);
 
 	wake_up_all(&resource->twopc_wait);
+	/* for wait_initial_packets_sent() */
+	wake_up_all(&resource->state_wait);
 
 	/* Do things that where postponed to after two-phase commits finished */
 	apply_update_to_exposed_data_uuid(resource);
@@ -6101,6 +6103,7 @@ void abort_connect(struct drbd_connection *connection)
 		if (test_and_clear_bit(HOLDING_UUID_READ_LOCK, peer_device->flags))
 			up_read_non_owner(&peer_device->device->uuid_sem);
 		clear_bit(INITIAL_STATE_SENT, peer_device->flags);
+		clear_bit(INITIAL_P_STATE_SENT, peer_device->flags);
 		clear_bit(INITIAL_STATE_RECEIVED, peer_device->flags);
 		clear_bit(UUIDS_RECEIVED, peer_device->flags);
 		clear_bit(CURRENT_UUID_RECEIVED, peer_device->flags);
-- 
2.53.0.windows.1

