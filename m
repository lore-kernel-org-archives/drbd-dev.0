Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908236;
	b=uvm93JxWOQjnvil8QVgwOZopfbIIEVhBk0s9JCiNxoVm4vqMI6IZZLKgtQCPY9HKcY2+
	 IoBgnCv1BnWaAIlTfbBVzGJEfQZc8XG/dP4YsIdDXEudQkq4JQq84aVAr4VuXowthAjNC
	 Hv4sz0NG5g4IXSJb2Yv50gDI4OvcpEvi7Z9sOpT9FCzBLY3I3BHqPoCaPz0cWNgsnO9Oz
	 nJzD11wKgxh4+OY1WND4QD0tCHaIb1WailpUh5CQ+K2pf2M+MtUT15EApoVyMAnwH23vH
	 uweUa8qkM+T2HTGCVg5A9Z+2tiDkQFiKNBkc75Dyn2GNpMIto7JH1r3XTWlpdycy7IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908236;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=JrBIqDJ8sfW0FOWHxdsqsymm7iDWiXTHZcv5ATwn5VI=;
	b=OTDBR8b2rJSqU5R9q77AtRSAJDcYgMX4o3/joL4MWO3t18UjyGFyPrAjvzPPYWetICqC
	 KP3J5v24l2W09MNinjJLklXiQ10kKQRU3sA3/6babTYdJfEg1kwTv5alKi4a2FyGrHwcn
	 GiKWZjBU0qPfiRW5Mh8IGmQ5xEVfy3x7c2vCos7uh9nk6yjmnrsqaTq7JYhp0KiGep3Ij
	 qZ9++GyQbVejb7217HKasQljskstk7xaKxH/AhnCTZ1K5WXg9LSx5mJBAWZZDZgYu1Xnc
	 DdmTBiqGd3IpL/eV7F0oObiwX5TRdWL68a3qqmM9JDzakae8dlbXdQEQER2IbAQjyTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b="O+/6p9S8";
	arc=none smtp.remote-ip=43.163.128.43
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.43])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6182606A31A
	for <drbd-dev@lists.linux.dev>; Tue, 22 Dec 2026 02:57:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6182606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=O+/6p9S8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797908231; bh=JrBIqDJ8sfW0FOWHxdsqsymm7iDWiXTHZcv5ATwn5VI=;
	h=From:To:Cc:Subject:Date;
	b=O+/6p9S8c/QOGf9jbF3auiIZ/x7xHHBlUt1FciU4N+68NUhGL1wsWRn0r5nGFk3F3
	 xi7RlYuJwnFbGrGl9JYa1p0hr7mpk+ihpaq7kk9BooZaycCBlgD0/QlyV6siELU8nh
	 5tNNlVyhc/dGzbm1bG1UErslQ0mzAa5faEecOyl4=
Received: from server36.. ([2001:da8:b000:6213:5e7c:5217:a5c:3fbf])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id E489307A; Tue, 22 Dec 2026 10:57:08 +0800
X-QQ-mid: xmsmtpt1797908228txqlf9ovr
Message-ID: <tencent_CE30CAB98F2FBBFE2D38F4F37D9EB80D940A@qq.com>
X-QQ-XMAILINFO: NirymN0fup0HOVHSkGtfibbldaE6LGBLM3KTKruWmcZIi+t/lImBoQ/HJSKQfJ
	 Wf9SF/wrK1jPkxJkXBr2GFP1ASmNOe5ca1EA6JkvA7SasD9oIGY/XvywRf2LPGBvYBPqQNNCO2aG
	 VU51FwnUk0fWsNE7x2n17LA8XH9fcx9zh23nT3cth6KRg6q3H4IrkdDmzqt/EhkV5b834J57pu5C
	 nXZksddO3/9p2/AQVAYw4EVmEa46dBc74wUXHCvR1P6eUi3eczStGLw55tH8CMTrRE/NRlbrIRs9
	 SO/BFjG4d88rQoiQJRboHzygxgmrz9XQro/IPjGs/go3v6ubEFG4IKLO9kQWMrhDgGTkBF1sBucr
	 YuxeBwvxZxMoEF8j3GQG3dJTuMtPoCiW1l+jWn7AINq87b/OWCUGX5QqJSIsAXeyEC97c05B7GgV
	 /p7vNk0kiALUbB+zYWf3R4amnUkLg2xZZL5ItNIrtrdHEje21Bml8VRT14EpXmwmJVEVvENzrlzp
	 nyoglzeA5wMLT02Y4oAlS+fwyacYDm5FI5zpSb2EhocxorI6V3yBBlAQWwEWE6d9EDDbsXmUvVTL
	 cZsfgtTYzdBUQhwbbBC3eH9Bt+H54Pn46oW1eGiBQEneswqexIIMnq4NcpyDIwhKtrBzl8acGc3z
	 vJLBNLLjXMySlI27+lg8qMg5BBSRKB3/s7wbm3rqTGDeSjbHPAywnTz0m8s5Y2gKERwDq8iWOttu
	 yLUiTspJ06Q31WhcSoWdHT7fa7clazlaCu5tTSz3p6imC9m+KRhVh8G1gCEKUml2OWwaUWHcqiOu
	 hJvaQvWmWVB67PYpJFhydPC+7fiCvjM7YPlYnNOIyv0uaofsPRiDb+4x9V4NJwY0Xm8QAWnOpwhP
	 4reUrhD67B1zO/dvnJ61ljBU2XVCx7vv3NgEKpqTyKpmeylqNe1FS4JpnvrdfRqU+E0H9GkAQRee
	 mtl5LPWkbWcfQ9ec9i8O3newiRe7lNUEjVHJPRG/OOEs2oc3Jp3ghGoyKJGOCPMF2KaPw9rqdjfJ
	 puBtxgOadFLYmrZgWynhkaa5BvdqctYBhLROJR/6OklEpxMRkVTxs+e2Szs4PPGZgamHUjvJQ3Op
	 1ZSPD+
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: Syh-Xiong <1850029304@qq.com>
To: philipp.reisner@linbit.com,
	lars.ellenberg@linbit.com,
	christoph.boehmwalder@linbit.com,
	axboe@kernel.dk
Cc: drbd-dev@lists.linux.dev,
	linux-block@vger.kernel.org,
	Syh-Xiong <1850029304@qq.com>
Subject: [PATCH] drbd: fix net_conf TOCTOU and use-after-free in maybe_pull_ahead()
Date: Tue, 22 Dec 2026 10:57:06 +0800
X-OQ-MSGID: <20261222025706.801626-1-1850029304@qq.com>
X-Mailer: git-send-email 2.34.1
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

maybe_pull_ahead() obtains connection->net_conf via rcu_dereference(),
reads on_congestion, then drops the RCU read lock before continuing.
The remaining net_conf fields, cong_fill and cong_extents, are
dereferenced later, after get_ldev_if_state(), while nc is no longer
protected by RCU.

Configuration updates (drbd_nl_chg_net_opts_doit(),
drbd_nl_connect_doit(), receive_protocol(), receive_SyncParam() and
w_after_conn_state_ch()) replace connection->net_conf with
rcu_assign_pointer() and free the old object after the RCU grace period
(kvfree_rcu_mightsleep() or synchronize_rcu() + kfree()).  Once
maybe_pull_ahead() calls rcu_read_unlock(), that grace period can
complete and the old net_conf may be reclaimed before it is used again,
resulting in a slab-use-after-free.  Even without reclamation, the
congestion decision can mix fields from different net_conf versions.

There is also a check-then-use TOCTOU window: the congestion policy
checked via on_congestion, the thresholds used for the decision, and
the resulting state transition are not serialized against net_conf
replacement.  A concurrent configuration update can disable the
configured policy (for example, switching on_congestion to OC_BLOCK)
or change the thresholds after maybe_pull_ahead() has checked them,
yet the stale snapshot is still used to call start_new_tl_epoch() and
_drbd_set_state(C_AHEAD/C_DISCONNECTING).

Fix both issues:

- Snapshot on_congestion, cong_fill and cong_extents while still inside
  the RCU read-side critical section and use only those local copies
  afterwards.  This prevents any dereference of nc after
  rcu_read_unlock() and keeps all decision inputs consistent with a
  single net_conf version.

- Replace connection->net_conf under connection->resource->req_lock at
  all net_conf update sites.  maybe_pull_ahead() is called with req_lock
  held and keeps it until _drbd_set_state() has completed, so the
  configuration cannot change between the check and the action: a
  concurrent update either happens before this call sees the pointer or
  waits until the state transition is finished.  This closes the
  check-then-use window and makes the policy decision and state change
  atomic with respect to configuration updates.

The new lock order is existing mutexes -> req_lock; no code path takes
conf_update or data.mutex while holding req_lock.

Fixes: 607f25e56ee0 ("drbd: fix drbd epoch write count for ahead/behind mode")

Signed-off-by: Syh-Xiong <1850029304@qq.com>
---
 drivers/block/drbd/drbd_nl.c       |  4 ++++
 drivers/block/drbd/drbd_receiver.c |  4 ++++
 drivers/block/drbd/drbd_req.c      | 18 ++++++++++++------
 drivers/block/drbd/drbd_state.c    |  2 ++
 4 files changed, 22 insertions(+), 6 deletions(-)

diff --git a/drivers/block/drbd/drbd_nl.c b/drivers/block/drbd/drbd_nl.c
index 6f5d059394b3..88468615bf2a 100644
--- a/drivers/block/drbd/drbd_nl.c
+++ b/drivers/block/drbd/drbd_nl.c
@@ -2515,7 +2515,9 @@ int drbd_nl_chg_net_opts_doit(struct sk_buff *skb, struct genl_info *info)
 	if (retcode != NO_ERROR)
 		goto fail;
 
+	spin_lock_irq(&connection->resource->req_lock);
 	rcu_assign_pointer(connection->net_conf, new_net_conf);
+	spin_unlock_irq(&connection->resource->req_lock);
 
 	if (!rsr) {
 		crypto_free_shash(connection->csums_tfm);
@@ -2677,7 +2679,9 @@ int drbd_nl_connect_doit(struct sk_buff *skb, struct genl_info *info)
 		mutex_unlock(&adm_ctx->resource->conf_update);
 		goto fail;
 	}
+	spin_lock_irq(&connection->resource->req_lock);
 	rcu_assign_pointer(connection->net_conf, new_net_conf);
+	spin_unlock_irq(&connection->resource->req_lock);
 
 	conn_free_crypto(connection);
 	connection->cram_hmac_tfm = crypto.cram_hmac_tfm;
diff --git a/drivers/block/drbd/drbd_receiver.c b/drivers/block/drbd/drbd_receiver.c
index 3799b8dece37..b0291f321e64 100644
--- a/drivers/block/drbd/drbd_receiver.c
+++ b/drivers/block/drbd/drbd_receiver.c
@@ -3567,7 +3567,9 @@ static int receive_protocol(struct drbd_connection *connection, struct packet_in
 	new_net_conf->after_sb_2p = convert_after_sb(p_after_sb_2p);
 	new_net_conf->two_primaries = p_two_primaries;
 
+	spin_lock_irq(&connection->resource->req_lock);
 	rcu_assign_pointer(connection->net_conf, new_net_conf);
+	spin_unlock_irq(&connection->resource->req_lock);
 	mutex_unlock(&connection->resource->conf_update);
 	mutex_unlock(&connection->data.mutex);
 
@@ -3819,7 +3821,9 @@ static int receive_SyncParam(struct drbd_connection *connection, struct packet_i
 				peer_device->connection->csums_tfm = csums_tfm;
 				drbd_info(device, "using csums-alg: \"%s\"\n", p->csums_alg);
 			}
+			spin_lock_irq(&connection->resource->req_lock);
 			rcu_assign_pointer(connection->net_conf, new_net_conf);
+			spin_unlock_irq(&connection->resource->req_lock);
 		}
 	}
 
diff --git a/drivers/block/drbd/drbd_req.c b/drivers/block/drbd/drbd_req.c
index 70f75ef07945..327396bb8f9f 100644
--- a/drivers/block/drbd/drbd_req.c
+++ b/drivers/block/drbd/drbd_req.c
@@ -987,11 +987,17 @@ static void maybe_pull_ahead(struct drbd_device *device)
 	struct drbd_connection *connection = first_peer_device(device)->connection;
 	struct net_conf *nc;
 	bool congested = false;
-	enum drbd_on_congestion on_congestion;
+	enum drbd_on_congestion on_congestion = OC_BLOCK;
+	u32 cong_fill = 0;
+	u32 cong_extents = 0;
 
 	rcu_read_lock();
 	nc = rcu_dereference(connection->net_conf);
-	on_congestion = nc ? nc->on_congestion : OC_BLOCK;
+	if (nc) {
+		on_congestion = nc->on_congestion;
+		cong_fill = nc->cong_fill;
+		cong_extents = nc->cong_extents;
+	}
 	rcu_read_unlock();
 	if (on_congestion == OC_BLOCK ||
 	    connection->agreed_pro_version < 96)
@@ -1007,13 +1013,13 @@ static void maybe_pull_ahead(struct drbd_device *device)
 	if (!get_ldev_if_state(device, D_UP_TO_DATE))
 		return;
 
-	if (nc->cong_fill &&
-	    atomic_read(&device->ap_in_flight) >= nc->cong_fill) {
+	if (cong_fill &&
+	    atomic_read(&device->ap_in_flight) >= cong_fill) {
 		drbd_info(device, "Congestion-fill threshold reached\n");
 		congested = true;
 	}
 
-	if (device->act_log->used >= nc->cong_extents) {
+	if (device->act_log->used >= cong_extents) {
 		drbd_info(device, "Congestion-extents threshold reached\n");
 		congested = true;
 	}
@@ -1024,7 +1030,7 @@ static void maybe_pull_ahead(struct drbd_device *device)
 
 		if (on_congestion == OC_PULL_AHEAD)
 			_drbd_set_state(_NS(device, conn, C_AHEAD), 0, NULL);
-		else  /*nc->on_congestion == OC_DISCONNECT */
+		else  /*on_congestion == OC_DISCONNECT */
 			_drbd_set_state(_NS(device, conn, C_DISCONNECTING), 0, NULL);
 	}
 	put_ldev(device);
diff --git a/drivers/block/drbd/drbd_state.c b/drivers/block/drbd/drbd_state.c
index adcba7f1d8ea..e8ba447f593c 100644
--- a/drivers/block/drbd/drbd_state.c
+++ b/drivers/block/drbd/drbd_state.c
@@ -2076,7 +2076,9 @@ static int w_after_conn_state_ch(struct drbd_work *w, int unused)
 		old_conf = connection->net_conf;
 		connection->my_addr_len = 0;
 		connection->peer_addr_len = 0;
+		spin_lock_irq(&connection->resource->req_lock);
 		RCU_INIT_POINTER(connection->net_conf, NULL);
+		spin_unlock_irq(&connection->resource->req_lock);
 		conn_free_crypto(connection);
 		mutex_unlock(&connection->resource->conf_update);
 
-- 
2.34.1

