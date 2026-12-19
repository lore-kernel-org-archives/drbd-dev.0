Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797724244;
	b=uTsmvyzhUuU63tqxGRVyi/hXxH+5H6pdJ0KkVwBmOhdoFjbOI+9BuNEGkZ1UTC8V+Mil
	 1by52ALTYHZ61GMzsNn+KnokGF89UEDXUj/Eev4vOi52ndvmnUwG6OgYkBll7cVBiy9HE
	 hC21yjDGhrkP7k1wTSTjlkv2aLaepbKAZtQuIfYZN+lRz7StsX8rmh55IKZfaZil0GWWy
	 v0qTzRZglKZsEcmDS5GXo8vvyvOXkXmD+T2Nn4S30SbYPdiYhoGIb6xwEFMOE913cJlia
	 GYlTYwVu/zqU23eCiSc1imqQ4BB53ora8JUql0iCuk/Sdf0k3+oDT/VPmnss6TUuGZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797724244;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ag0FGnk+g5WVEGjb3BeVD/i2gTDogYdB2YFyEDDzaKI=;
	b=vDFgCWPfuLTiZiCaNWmFt7fyiTbf00R7Kii0kDRGH++kFqkUofPoTBL/MRBKMSEv+eAR
	 gfqhN1yM7zNpjWcmW+6yWSyGERRZH1x8ZCE1zcpRz5JI+DlkhAcNBsRfhHOEGnvMpZxOX
	 r2BJfX1TTJytYhgnN0MqvTJ0R6B7DDMfEwOYJmNts2zpmosaI7w9Xj9b6eokPfUcNtyk1
	 UWgjqf1bBKvPoHv6rnhrGFv7TVv0aET7pmkvH5M6ZHzjYCkhMlZ5xMJ5Z97hENVbDLxMc
	 ENo4OXvf4tuMi186fA4l5ufj8WsO3rN5kLSAhEbRDH3qmrZ8+JcCWi6Ec18uhoNqZrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D7x07mVw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71B97606A32F;
	Sat, 19 Dec 2026 23:50:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D7x07mVw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 880E51F000D9;
	Sat, 19 Dec 2026 23:50:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797724244;
	bh=Ag0FGnk+g5WVEGjb3BeVD/i2gTDogYdB2YFyEDDzaKI=;
	h=From:To:Cc:Subject:Date;
	b=D7x07mVwAml6wXrGTgCyuPcomvGZPAM5Azh0/+65dzcnWPJBp+/5nFdBj+e5DY/uJ
	 NiR+Gm7S/X4RLzeAQ4jYIREpUwpKPVouGcbUziSAX2qaTUTffb4VA7KZsyJithSrUR
	 mqzuieGoSzCguJqzJWNcALAyG7PUDEy2PNlUdX+0e2+2lOX3S2SZYHfBEw7Ulf+9Wb
	 BmoQeBsiWFf/H/125VFfh28MY5QShxXtjSTqymcFmgvO5CkPriU/+2+n44qpepBUan
	 LDfKqDUNY9nN51dM6GdhwYXeMjYiKsxaTQ+8fhHeAN96euFr/3ysk4qF0ZPfHRaWFr
	 2xXiDHh6NxzIg==
From: Sasha Levin <sashal@kernel.org>
To: Philipp Reisner <philipp.reisner@linbit.com>,
	Lars Ellenberg <lars.ellenberg@linbit.com>,
	=?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>,
	Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev,
	linux-block@vger.kernel.org
Subject: [PATCH] drbd: do not sleep under RCU or touch a detached disk after fencing
Date: Sat, 19 Dec 2026 18:50:42 -0500
Message-ID: <20261219235042.3708186-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: drbd-dev@lists.linux.dev
List-Id: <drbd-dev.lists.linux.dev>
List-Post: <mailto:drbd-dev@lists.linux.dev>
List-Help: <mailto:drbd-dev+help@lists.linux.dev>
List-Subscribe: <mailto:drbd-dev+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:drbd-dev+unsubscribe@lists.linux.dev>
List-Owner: <mailto:drbd-dev+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

When the fence-peer handler outdates the peer while I/O is frozen,
w_after_conn_state_ch() creates a new current UUID for each volume marked
NEW_CUR_UUID inside rcu_read_lock(). drbd_uuid_new_current() writes the
metadata synchronously in drbd_md_sync(), so the worker can sleep in an
RCU read-side critical section during a fenced failover:

  BUG: sleeping function called from invalid context at drivers/block/drbd/drbd_actlog.c:88
  RCU nest depth: 1, expected: 0
   #0: (rcu_read_lock){....}-{1:3}, at: w_after_conn_state_ch+0x275/0x520
   drbd_md_get_buffer+0x40/0x310
   drbd_md_sync+0xa4/0x1b0
   w_after_conn_state_ch+0x370/0x520
   drbd_worker+0x6a1/0x1380

followed by the "Voluntary context switch within RCU read-side critical
section!" warning. The loop also holds no local disk reference, so a disk
detached while the handler runs can make drbd_uuid_new_current()
dereference a NULL device->ldev, killing the worker with I/O frozen.

Drop the RCU lock around the call while holding a device reference, as
conn_md_sync() does, and take a local disk reference, accepting a disk
that attach has already installed. If there is no disk, change the
exposed data UUID instead, as resume-io does for a Diskless device, so
that a later connect or attach refuses the old data generation.

Found with slockdep.

Fixes: 43a5182cccae ("drbd: Delayed creation of current-UUID")
Fixes: 695d08fa94ce ("drbd: rcu_read_[un]lock() for all idr accesses that do not sleep")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
This is for the in-tree 8.4 driver and applies to for-7.5/block.
398e6c7c2c0e ("drbd: rewrite state machine for DRBD 9 multi-peer
clusters") in for-7.5/drbd removes w_after_conn_state_ch(); its
replacement loop already drops the RCU lock around the mint, so the
conflict resolution is to take the for-7.5/drbd version.

An attach that runs while the fence-peer handler finishes is not
serialized with this work (attach holds adm_mutex, the worker does
not); one that has passed its UUID check but not yet installed the
disk still loses the new UUID. I left that alone.

 drivers/block/drbd/drbd_state.c | 31 +++++++++++++++++++++++++++----
 1 file changed, 27 insertions(+), 4 deletions(-)

diff --git a/drivers/block/drbd/drbd_state.c b/drivers/block/drbd/drbd_state.c
index f1a5d899fd54a..52b6e69c98fa3 100644
--- a/drivers/block/drbd/drbd_state.c
+++ b/drivers/block/drbd/drbd_state.c
@@ -2037,6 +2037,25 @@ struct after_conn_state_chg_work {
 	struct drbd_state_change *state_change;
 };
 
+static void new_current_uuid_after_fencing(struct drbd_device *device)
+{
+	bool has_disk = false;
+
+	if (get_ldev_if_state(device, D_ATTACHING)) {
+		scoped_guard(spinlock_irq, &device->resource->req_lock)
+			has_disk = device->ldev;
+		if (has_disk)
+			drbd_uuid_new_current(device);
+		put_ldev(device);
+	}
+	if (!has_disk) {
+		drbd_set_ed_uuid(device, get_random_u64());
+		drbd_warn(device,
+			  "Lost the local disk while fencing; please tear down before attempting to re-configure.\n");
+	}
+	clear_bit(NEW_CUR_UUID, &device->flags);
+}
+
 static int w_after_conn_state_ch(struct drbd_work *w, int unused)
 {
 	struct after_conn_state_chg_work *acscw =
@@ -2082,10 +2101,14 @@ static int w_after_conn_state_ch(struct drbd_work *w, int unused)
 			rcu_read_lock();
 			idr_for_each_entry(&connection->peer_devices, peer_device, vnr) {
 				struct drbd_device *device = peer_device->device;
-				if (test_bit(NEW_CUR_UUID, &device->flags)) {
-					drbd_uuid_new_current(device);
-					clear_bit(NEW_CUR_UUID, &device->flags);
-				}
+
+				if (!test_bit(NEW_CUR_UUID, &device->flags))
+					continue;
+				kref_get(&device->kref);
+				rcu_read_unlock();
+				new_current_uuid_after_fencing(device);
+				kref_put(&device->kref, drbd_destroy_device);
+				rcu_read_lock();
 			}
 			rcu_read_unlock();
 			spin_lock_irq(&connection->resource->req_lock);
-- 
2.53.0

