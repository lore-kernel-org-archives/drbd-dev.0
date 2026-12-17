Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797476932;
	b=1VNq0f34D5XO5bYPeIpdKtd3lSC/WP6Jc9Nnr5SH83tSxVKSzGruVk3s0c3ED9SpxNXm
	 Odx4o6AA/N4pxKVCYWfvPnKNG2yMKo/MSTjZoYkQgL6fvGEwBfkdpHgd4KPNAzfH+i+JN
	 jcXSG1I9q7K99Y6KuHJtN6c+Q4Bd0MnjH09i4VGTb2N3KheNiEgm0tWZEpFnZ07ZNhSeZ
	 45zADCCqn3esAr6qjP/oMrNC0sTQW3RoPz6sX/Gf0PP5rCCbFqIWrKTWfEJp8phqPm8fY
	 m5+JDhuyzdKqaUWil031Pl5vAjzjXHOwg4GXmbjMI4n+i3s+cjdrgnk08Zz8j7PYU+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797476932;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=FTiyeTW28Hhn+UM+nKQTt8zTc8NOBY/Tln8kVJETRkM=;
	b=fM3gP1VIb6j3rBeQMjI2lvNJXnhNXbKytftMhaswvq0kUxkes7Emw6Z7gtuP/cnLtXCZ
	 TeeT5u9ULmAKuwc/taJyKD13vFIATC9stbS3gI6uCsIQ6pfk4rmAhu2DMadOi+nKK6uKh
	 EASnDeJ9ZM4fbD4G/aoeE0ZWH4dWPiB9JEFZHlJIAbvNJmMEProDl5pu4l8+qUL9P7hR8
	 iFHnwMl3rXuvegTGNZJgykabKkK/AyZETwbP3sf03Q1q3mXpXCTB47ZBx8EfPS2jsC2ZO
	 pDobxZvFt2lS2LSOxpsFLm55qVjRkUSMoFal4rO/RxWvEOJBbMEInWjnv3e3A65DSrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="WGFmX/0E";
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6192A606A320
	for <drbd-dev@lists.linux.dev>; Thu, 17 Dec 2026 03:08:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6192A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WGFmX/0E
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f53ed6a424so1903255ad.2
        for <drbd-dev@lists.linux.dev>; Wed, 16 Dec 2026 19:08:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797476930; x=1798081730; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FTiyeTW28Hhn+UM+nKQTt8zTc8NOBY/Tln8kVJETRkM=;
        b=WGFmX/0Eib74xZUHOgmLeP3GaqHZ8RchEsd7gXCgWAZorahhsDWchop6A3+MBx/8u4
         Nw8vGsLfhDwdd24v6925MCmlRKDWLImPwrGjilzq9rzi6ZIG1KoCuPUGefngyffe+7Pd
         rcAqQPVxLzrzHZao2NMPJuK5OWIrCX7D8uyXbCHSWE95ZnBE8a3PYBQdZZ+BdLLbmpZB
         afGDK/XmqkElH6TwRdbKvdmVJUXlc4DWxM7+wC5ZOKkeN1Z8CIrXi95nPFc4P2o5XYOi
         r3Jdv5XsLpq+wLxIT7p62z2NOPTjqW7832XN6uME4Nv/DnKWO3c1EFdbB2Emc5Oo3Wdq
         LvMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797476930; x=1798081730;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FTiyeTW28Hhn+UM+nKQTt8zTc8NOBY/Tln8kVJETRkM=;
        b=BYhsVYHyglypAHEIVVLJJ1oxl4KXqZibBW0xeikZ9lxVqsMXa6LV4TFXl+5nPQa5ys
         Ev0e/M2joaaJN1ww3WLM6pcaKpZD/YpoXVPKpAJk2Trn1fKT8FVzy4MDsHHjr0wvvzdU
         T4eLvsnwd/0ovRRqeO/SIscmiqDJuBuDc4qiOJYPnUTZ/o9kFur+/1DdCSo9zATzPsDd
         uLYPMfTN6TGJlZtnCGC2VfG+s7i1biIfMJAl5EHYND9+txUQ3tk7AvxcygTKkuhj0NzI
         HPoDQrSWK64UzX0lG2ylZGqREn9aQhlGXrcuyUWyxK6KVO0csrZ2Q/M73rq4LB/iEt7c
         UXwA==
X-Gm-Message-State: AB4q+uGnXRecuK/4anGa4K2hWKlvm6fHBu/NF3XfcWfay1c5146gpatt
	/u37OacVEHj+eePkj6CR8Vtw2TX5ukjps47ZpSAeB93ylqFflxc00LM=
X-Gm-Gg: AZFdTZe+SyGer+ZVDiwNy54sWnSXXUut55cKksU/Tpcq4FJs7vYHHphtR35nyc9wjfL
	D9TsNzXQUJRmNHXvxtPupkiqLT+73GAPfF2iRnhXL94BbbCVNr1gM0PjR7Vpm+OrMwaJzz/xsbP
	GCteEilSHX2r6NAcScV/mJBmM7RLjzSl6m0zdMBos3y3Xfu5DEd6TrPn+ZInLtCmnjn43jRrGYl
	+pqZdQCXtW17aywBpqit+KZrAbzxL1l+L1ACLo8Ri5zs1DniHQGZCeOksRiGsZrqjvhYINNnkwx
	u78KATzBkyocTL2n7brYbmfDQl8QCkLRNPf20t5KoJvBI6dyEgY9nhCD5gXylKthdj0Ck/m2gOT
	TouswJp5N9VWQYrlyxE8+z0aMacLMGBqw+qjdhqy4aBWNhGFU9pwZF7wG+0p0OZvsdJgxPYVMfi
	NoLEvwQz1+6HVP8FmsPuurX2nOH8oVsf5aAP/6AlmjyCxxGVO/sx4r7AlR3Fq8+qqiOI3MeH6Tx
	5MPWDsREBW2wVVn9IImytFyCSjmmfrITxpMRBX73TNaY7RCfZhNYMOUC6Y04VKT89Xc4eiLTkKl
	krNiCw+/s64zxxFRWB6J5TZnqhGfL1EbcbtxhI6tGr6IsjK3PgxbLH9785uGE15dIlOd3BAr85w
	HxPDqqvYz0ne0tqYq
X-Received: by 2002:a17:903:1a10:b0:2dd:ad73:5b6d with SMTP id d9443c01a7336-2f548b7207emr4380425ad.29.1797476930401;
        Wed, 16 Dec 2026 19:08:50 -0800 (PST)
Received: from localhost.localdomain ([103.175.98.14])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f53583882dsm18915365ad.2.2026.12.16.19.08.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:08:49 -0800 (PST)
From: Yuyan Dang <dangyuyan0427@gmail.com>
To: christoph.boehmwalder@linbit.com,
	philipp.reisner@linbit.com,
	lars.ellenberg@linbit.com,
	axboe@kernel.dk
Cc: drbd-dev@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuyan Dang <dangyuyan0427@gmail.com>
Subject: [PATCH next v3] drbd: fix peer_device conf and rs_plan_s memory leak in drbd_create_device()
Date: Thu, 17 Dec 2026 11:08:30 +0800
Message-Id: <20261217030831.193-1-dangyuyan0427@gmail.com>
X-Mailer: git-send-email 2.39.2.windows.1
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

In drbd_create_device(), create_peer_device() allocates a default
peer_device->conf (32 bytes) and peer_device->rs_plan_s (128 bytes via
adjust_resync_fifo()) inside drbd_create_peer_device_default_config().

However, if a subsequent step in drbd_create_device() fails (for example
idr_alloc(&resource->devices, ...) returning -ENOSPC when a duplicate
volume number is requested with a new minor, or
idr_alloc(&connection->peer_devices, ...) failing), both the
out_remove_peer_device and out_no_peer_device rollback paths directly
call kfree(peer_device) instead of free_peer_device(), leaking both
peer_device->conf and peer_device->rs_plan_s:

  BUG: memory leak
  unreferenced object 0xff11000028301dc0 (size 32):
    comm "repro_drbd2_lea", pid 9396, jiffies 4294950542
    backtrace:
      __kmalloc_cache_noprof+0x55a/0x720
      drbd_create_peer_device_default_config+0x45/0x110 drivers/block/drbd/drbd_nl.c:4822
      create_peer_device+0x24a/0xa20 drivers/block/drbd/drbd_main.c:4363
      drbd_create_device+0x14b8/0x3410 drivers/block/drbd/drbd_main.c:4569
      drbd_adm_new_minor+0x451/0x8b0 drivers/block/drbd/drbd_nl.c:8192
      drbd2_do+0x63/0x230 drivers/block/drbd/drbd_nl_drbd2.c:1967

  unreferenced object 0xff11000039011d00 (size 128):
    comm "repro_drbd2_lea", pid 9396, jiffies 4294950542
    backtrace:
      __kmalloc_noprof+0x5aa/0x850
      fifo_alloc+0x22/0xf0
      adjust_resync_fifo.isra.0+0xc4/0x680
      drbd_create_peer_device_default_config+0x95/0x110
      create_peer_device+0x24a/0xa20
      drbd_create_device+0x14b8/0x3410

Additionally, in drbd_create_peer_device_default_config(), if
adjust_resync_fifo() fails, the freshly allocated conf is returned
without being freed.

Use the existing free_peer_device() helper in both rollback paths of
drbd_create_device(), and free conf on error in
drbd_create_peer_device_default_config().

Fixes: 0375d719bbc3 ("drbd: rework module core for DRBD 9 transport and multi-peer")
Fixes: 4e54202c982a ("drbd: rework the netlink core for DRBD 9")
Signed-off-by: Yuyan Dang <dangyuyan0427@gmail.com>
Reviewed-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
---
Changes in v3:
  - Add Fixes tags for both affected commits and Christoph's Reviewed-by tag.

Changes in v2:
  - Resend via git send-email with intact tab indentation and no line
    wrapping (v1 was whitespace-mangled by webmail).

Reproduction & Verification Notes:
  1. Create a resource via DRBD2_CMD_RESOURCE_NEW ("r0", node_id=0).
  2. Create a connection via DRBD2_CMD_CONNECTION_NEW ("r0", peer_node_id=1).
  3. Create a device via DRBD2_CMD_DEVICE_NEW ("r0", volume=0, minor=0).
  4. Request a duplicate volume with a new minor via
     DRBD2_CMD_DEVICE_NEW ("r0", volume=0, minor=1), which bypasses
     pre_doit and fails at idr_alloc(&resource->devices, ...) with -ENOSPC.
  5. Tear down the resource via DRBD2_CMD_RESOURCE_DOWN ("r0") and run
     kmemleak scan.

  Before patch: kmemleak reports unreferenced 32-byte (peer_device->conf)
  and 128-byte (peer_device->rs_plan_s) objects on every failed call.
  After patch: kmemleak reports 0 leaks under the exact same reproducer.

 drivers/block/drbd/drbd_main.c | 4 ++--
 drivers/block/drbd/drbd_nl.c   | 4 +++-
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/block/drbd/drbd_main.c b/drivers/block/drbd/drbd_main.c
index e5fb543c3..090ef0148 100644
--- a/drivers/block/drbd/drbd_main.c
+++ b/drivers/block/drbd/drbd_main.c
@@ -4662,7 +4662,7 @@ enum drbd_ret_code drbd_create_device(struct drbd_adm_ctx *adm_ctx, unsigned int
 
 		idr_remove(&connection->peer_devices, device->vnr);
 		list_del(&peer_device->peer_devices);
-		kfree(peer_device);
+		free_peer_device(peer_device);
 		kref_put(&connection->kref, drbd_destroy_connection);
 	}
 	idr_remove(&resource->devices, vnr);
@@ -4679,7 +4679,7 @@ enum drbd_ret_code drbd_create_device(struct drbd_adm_ctx *adm_ctx, unsigned int
 out_no_peer_device:
 	list_for_each_entry_safe(peer_device, tmp_peer_device, &peer_devices, peer_devices) {
 		list_del(&peer_device->peer_devices);
-		kfree(peer_device);
+		free_peer_device(peer_device);
 	}
 
 	__free_page(device->md_io.page);
diff --git a/drivers/block/drbd/drbd_nl.c b/drivers/block/drbd/drbd_nl.c
index 1e879a3f7..9db0e9f9d 100644
--- a/drivers/block/drbd/drbd_nl.c
+++ b/drivers/block/drbd/drbd_nl.c
@@ -4825,8 +4825,10 @@ int drbd_create_peer_device_default_config(struct drbd_peer_device *peer_device)
 
 	drbd_set_peer_device_conf_defaults(conf);
 	err = adjust_resync_fifo(peer_device, conf, NULL);
-	if (err)
+	if (err) {
+		kfree(conf);
 		return err;
+	}
 
 	RCU_INIT_POINTER(peer_device->conf, conf);
 
-- 
2.47.0
