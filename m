Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401910;
	b=RXvj6B9FlsQdbISLHH6DiepmcflE8AGfUaMM4Mmud6z6NV7uKthAle03n0QZEjaucU+W
	 E7kSidRsOKsk9Z9fKZVKE2fooS+bW+LZS7wYDuD2TNP4Z4mRwDaADYIraS5WVOk83qasW
	 bScvi/UoG5f7aBw/TZp7wh4v787VsgsaUJVTvfiKQatbxLvCEswfOkNXhutWg+AWOk23L
	 yohrhQOUo3X2zfElmljaQSwfEsEDFSLzU+VOnNbDUM7n1i5SbJo0XZLvR07KTLkmjl+Mm
	 RThH7xMoI5csCiB+CsLOSlZyFYNyxtSDCiTt+jws0amoBwcIM4NEeSsgH1DDB3Yxg4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=GobeQ4rwj08jWUE85f80waoXtJzssElcADJu0Wq935g=;
	b=Irw2OzT9+gP5s8P3QbuwuUbcMr102hY9X5zypx7Y1XF442xCmDLcYrsxTctrmLNmUAhT
	 X7XJNt/a6hEczhtwkJlAOVdmeS95nl8Xy8szbFlU2hJ9xz5mJgfs048Q6fE3kP3g4kroq
	 upOT77lHmfGtjguRfDjYSt3EZ18RAWM+lpyLoD8j+l2ClBTEMFHesdRGMDMI1g1Y7BnyV
	 7N8RTYaRc1qQspOGJPblXePwMa/nElwRUahtI0U4Jcb3ufPVJ0Bb6qPsV+OwcA+ZOWILN
	 NR8qzMbYwybj0ReKUELbNC090XO0lDI3H9xLhNX+mX1JhxTOkB6m4YOpnatKRm5etqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="t/2DeUJ6";
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C2B9606A327
	for <drbd-dev@lists.linux.dev>; Wed, 16 Dec 2026 06:18:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C2B9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t/2DeUJ6
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce1af1d8f9cso995300a12.1
        for <drbd-dev@lists.linux.dev>; Tue, 15 Dec 2026 22:18:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797401909; x=1798006709; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GobeQ4rwj08jWUE85f80waoXtJzssElcADJu0Wq935g=;
        b=t/2DeUJ6jLS1LHQRpeXp9ebOpYatYC4xqLtlhvsZntV2MZy/q2omBb6BeFX3MlbfIa
         y5hbSFMpSqZXz8k4rZk36nvJHq06GN6So/4mwZiyGp1DbUUvafCo8TlibSSwpvqGyWIm
         Jya7kwj/vcZZZUIkoEf076g/8MYg626XrUcz606t7rbvArMI+TsAXrYElRy2aSn+JMyW
         lqDUwfR51ukTGvPXmiqAF/nKP1N9TUEWiTyBJI2srgO1P2stC9Afcx3FKXZMzVC8TiwK
         HbEPtkeE+7Jp33J3BKGV6A1SgK+TI3dUZAwncTb3FeWleXIRQ73CTcHuQbspPfgi9tJu
         Xb0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797401909; x=1798006709;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GobeQ4rwj08jWUE85f80waoXtJzssElcADJu0Wq935g=;
        b=Y9zXitCRaKJraPd6URpCKgsle8kOideAnApNe6FkCnyBDa+7Byc7uS3EIHFs6n1P4m
         fy9tYLPOiC3RWfhijRkhR1QbyF+kxRAnpuYh51m4nAAyA+vUtKFwQt72j+iySFsWGHmL
         +gnXkxxpdoACHIU8w/BaNEQjQs6pphcYLyT9JzgN7YBBiMaX1flhrkAuvS1b0fCXx0yR
         WAbRAUnaeTWKx/H9SwHQt6L7NkLlFexkftCFe2YXqeOqRxyD2yy/afP4PUmscnbvGwNb
         dPn0oxgY1kuYaUO/PweM3J8L2lf0IRZLAHkIPdVkvaxVwRKob6nC0J5SOyE/Qlivj0J0
         lJuw==
X-Gm-Message-State: AB4q+uGFp6lE1ty/qTCKgiLY9FiH7t8iQ4I4zfQkEPmneOvST6YFF7vY
	wb5kVCD9vgmgoGHG3xkO5tOPIxzJ6PsxsXv2imTlovsSvvB2eFxJoMU=
X-Gm-Gg: AZFdTZdbTW1JXF6yZaPUZyNP/jYePp/e76uJyzOQxJ1yKlCvjWZNHKFbInzeGIV9swJ
	ECBwji98e/3JZRqQlQ6TBfYezVlIZ4GLAzFDrCksd2Hf5eHVYYV0XYHRuDGfZ9iem1QysqtCw+l
	Cy6/vatL1e88+Meg5U5PFIfPnNLBibZiJcvixHECY1/r8HxSHtSU2R2kY+/W6G/R9QPGlSUq3yb
	2qN4xB2v2RI8zcjlju3OATnia8dKP/wXbD6NekZotLDa2mCmPXzTghi+IQA84tRpGjzeWL/luZw
	0RGsYeUdk8mPZ8TCSk9Nci8y8O8e2KcJsUtxw+Dk3nWfLD/QDmd8CjxWV8CiDIAyT16G5WuHBDH
	pbbVmh9+QulgTdEVMN2BY/vakd9yV095Kqxd2pm/3taP9DFvEqzoKWJiwsTme0GNmMQyD0yzLZS
	N1hxMUu/OOZWusdGo/hSoVVg9KBTr60IR0fvw5K4xDIhXAnhupW0f29Ii6jqK8KRuiRyVL2RfWh
	lEPqirLRbrKYoX4pg5OgZg0kdzOAcWv/EvpSn5TiuuyCjETVfuKVCt1TuxUGQoR1/j9sWWS/PRd
	hp5jD83GoFTnBuQID6aWGi4vWZRFM9zfe5kjkB7Ht1qki1RgntwzFBMQoyWuAY9R1wUqzF9ooHt
	ScWlGuU/KcvTKr2BZ
X-Received: by 2002:a05:6a20:a10b:b0:3fa:e66a:fc52 with SMTP id adf61e73a8af0-4285efcccb8mr1184744637.26.1797401909457;
        Tue, 15 Dec 2026 22:18:29 -0800 (PST)
Received: from localhost.localdomain ([103.175.98.14])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3da80d89dsm1494864a12.4.2026.12.15.22.18.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:18:29 -0800 (PST)
From: Yuyan Dang <dangyuyan0427@gmail.com>
To: christoph.boehmwalder@linbit.com,
	philipp.reisner@linbit.com,
	lars.ellenberg@linbit.com,
	axboe@kernel.dk
Cc: drbd-dev@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuyan Dang <dangyuyan0427@gmail.com>
Subject: [PATCH next v2] drbd: fix peer_device conf and rs_plan_s memory leak in drbd_create_device()
Date: Wed, 16 Dec 2026 14:18:02 +0800
Message-Id: <20261216061803.397-1-dangyuyan0427@gmail.com>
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

Tested on linux-next (next-20261211), corresponding to the DRBD 9 rework
series ("[PATCH v6 15/21] drbd: rework module core for DRBD 9 transport
and multi-peer", Message-ID:
20261211175147.688458-16-christoph.boehmwalder@linbit.com).

Signed-off-by: Yuyan Dang <dangyuyan0427@gmail.com>
---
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
