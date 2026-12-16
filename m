Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797393533;
	b=5SM9/rn9Hl0qu9lge/pLeVg9wTjIp75//1uXlaoyEnHmjaqfYnhax2xXKn9XrmnTdJq+
	 twF9kFOCiA232onUN7sIXejtOGI39MDW27uZqWt4gP5HRxHfaOVxADHoowG7csjctuPXV
	 Dp3MrYGNlHZfH982WvDGn6oTvUTq9WvBuqGBmKwAzXCSqwassCgoTlTcq8KOyYcM4mmmn
	 PNE1Wdish2P5UfiEDaSYsEf9AQ/bK4u+RvNaZVIHvfdHvfI978XvaD9XCRhBLmG3VGwnC
	 NEqxX3Dp2cjs+XWXYSuJfcDxsaEz1oeFbNmDCg8crD4OhPnBNGBhN3LfVq37JJxXK6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=vhiKDUU2uLNk1gALobwpgFWtd2WKwF474X0XLjG2T1U=;
	b=zpltrBEkhcM207dutj7a1BPP0iFiXhDL0gcgPzzVkir7eKmULX0Enz5SMZNjzIudqXFY
	 tJUnrdZPi3e3+mLlSkTUtjsuA2FtiBtkGzHqorEiwNPQYr9GLY1U4bu9ySAnofU5Dger0
	 pSDV8bcjN1xgOL1tA2xyOTgQZtG8tBAI6enugI1zAFNrwh8KcZdnej9JcEAa09Jh9bY/e
	 rLfgy8joPzo/5dXh2Ged16Qrkcv5Sc3CGs5lkMs0J1cd0NaNf3URCF70F04uWjQGqhC8T
	 i8HRVoRMNkKujCxqAfZEJvxGN6tx8JFLJs3/HQg6+sg/fbnysIJ9JDJ20UQA7Li/JDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YqU8FTDf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87483606A324
	for <drbd-dev@lists.linux.dev>; Wed, 16 Dec 2026 03:58:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87483606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YqU8FTDf
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-716d052dc23so666890eaf.1
        for <drbd-dev@lists.linux.dev>; Tue, 15 Dec 2026 19:58:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797393532; cv=none;
        d=google.com; s=arc-20260327;
        b=Oza1aAttpQObmdWJHozriloybO6guRkkw/S/345iqnPAv7a0JLYmccIRAMMyl0nhgD
         AXWPDki92EV1c6krIoqfJf0eiX9z0/bzM89sA43AvOiDbu1XnuwtJxyVpMSqN3dsGtTR
         /SoAkObP6DlQJjUIaI26wuWq3HWps4zKM3HYCyOUSi5Uz/EHViC880rgGPyAlP8dDzkR
         3eiv8veqX6dkBqDzZnR7IYHfm9biU/mUbEvZD2CFzIIUWNMtZU1s8q4DiBf3eQJ6WRi0
         gDDlU+itWaHGfHAnHW1x9Vcd5AdoXmcS5WQbCqxcdVnorPALtBw2lmK61RlMn6quFQki
         xIMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=vhiKDUU2uLNk1gALobwpgFWtd2WKwF474X0XLjG2T1U=;
        fh=R8sYhBOQH54NyoGQe3P5AM6u6zkFMrE201SWKOaQozg=;
        b=B7O/wyqWGihoTWxgocjphvRAGiFw3ZqZfN2PcQrkaTRAoXAs4OK4xg5tYiOqvn4eq0
         0He4QiDILUr1mtRbySL5VjJP+Y+FqTjokSir58vkqjTX1ztijLGUAOoH/ufkHWS+czWu
         0iulBtIDFKaymBJ3soErpGEwdtRDHFHLl20ubHjNeh9GUk+WF4X5CbtjPAMKKljjPy7B
         xJXYWbrcNZ4ime3WHqJr0cQ4O2Ugllu9Fn6KebrE7lU87bjjfjQYCVBSxIlvhoze7gyr
         BaUkFCuC/5AYySbc0bkaVa5B3SIzf0FGWqMzRPnkGr2jrNkFxsRG0kUECRQkO/HgFpQV
         Fr6Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797393532; x=1797998332; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vhiKDUU2uLNk1gALobwpgFWtd2WKwF474X0XLjG2T1U=;
        b=YqU8FTDfMdpxhtmhysVwKpboYCwnPSOsK3kl+1qiUboPG4gIdoHr+yOS/fHgM865vk
         3xlKoDM1a37Dw7vVkZoGdzyjxWZEli5QyR54IwkfRNOhMs6n9Bo3Y4X/ja5onjjS67xY
         WmGDB6o0gdfmj4HpXQaB82yN0H8NKmMuCePuxb7vKZll0A0G9hdSquzH4SeEyi1wyQ1H
         VGjgNoWFM9o+vjySkITj52+x3sAhl1Wfj6TptJ6pYPrejstcNqjWaHATN4DN4QVP90Ws
         BmqBHQWLb2SyhMlC+xJ47D6sxTObm4DKuVN4mMW9YoELVyuwGDbSsa88ptlDa885BdzX
         Sb9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797393532; x=1797998332;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vhiKDUU2uLNk1gALobwpgFWtd2WKwF474X0XLjG2T1U=;
        b=mAMHJOHb6Xue8c3aIhJRvNQxMZcDTLop3lgQOcSmQAZqFg/2HMBiQoVLepBqx0swVe
         0eCT0zNI/wpHxDHSu9DmA//FCxGx2OXwl6+sQb1Dui6eB57RL+6tOpuder41GiiZ62uy
         1mcCHd9eNc0skJsReox1LJUgsq9gS6woXc/kns/GIqKk83AQcWGN37vQ37Df44rOyuby
         Zt0LfqSsjLaed31TI2up3zQF3Z8DgHtLfdOC4nl1NK6JhwMaJV6Co3Rm+fZafWXIjrlA
         t6FUls68rrqVo3jh5lXUspdOgUEJFZYs19md4X4BA44EL51rmZYZZl29RiloUy8xL9w/
         GEAQ==
X-Gm-Message-State: AB4q+uEUNmKV5KNP8KOp0xbaHdxvEBdgdyD7akH6lUZDc2YS3UU9NKNT
	VSkTXSSLQDLHVHYcC53EzXSRtXmceBOBjbV7C0Nm+tckBgGb4oWp8fhVq2OTDfyexKkjF9n+gBL
	VKSyAKY31tDEzEG9QeWToTLek8MITaw==
X-Gm-Gg: AZFdTZdezD+B0plobo/UGQb4GjQsPpDkB9GtsD8JVxbF+jIWAZA8kWfH9uNVGECnlor
	VU0fWMDwv3f4ZFELM05FkMKtr6HWtlNzhoYS+kGsmqEeL4xaI/iMelZl3HkRlF+sjgfHfRPxaVA
	cBiHodchqFp4FB0y45wxFvnrde7CXMCY1upYR3bDfij2vSs+reB+c35vIj2WOunvrAjl0OcZoBo
	1U8i31fpUPAte+a2dM074GruU6H7+7ji8qY6OYuiSG1dd+bKIgxQ2tbyyNo5yCU+g0aVKTvtKwK
	TVylOEi+6BIydOqzzKJcQFgY6jjhKWk/y1Ga4kAQCZjGCIbRhLHMYK1c2UiGeClr8DE4p6hv0UM
	soQhyKTMlnDY7RmU2WRIWvo3eq1uCJp6T2as/Dex4/Tv5/0EQdmW2lFXi
X-Received: by 2002:a05:6820:ec1:b0:71c:2189:a8b with SMTP id
 006d021491bc7-71f6759472emr1068723eaf.32.1797393532442; Tue, 15 Dec 2026
 19:58:52 -0800 (PST)
X-Mailing-List: drbd-dev@lists.linux.dev
List-Id: <drbd-dev.lists.linux.dev>
List-Post: <mailto:drbd-dev@lists.linux.dev>
List-Help: <mailto:drbd-dev+help@lists.linux.dev>
List-Subscribe: <mailto:drbd-dev+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:drbd-dev+unsubscribe@lists.linux.dev>
List-Owner: <mailto:drbd-dev+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: yy d <dangyuyan0427@gmail.com>
Date: Wed, 16 Dec 2026 11:58:39 +0800
X-Gm-Features: Aa3M54q4fJuf4rC9Hegrufrxz3EAFvtd7qnzSQDtQ2e9Fl-dCl8_byow_I9mU50
Message-ID: <CADCevRaGbVn6W6vqJAyKxzOa9mFUw73bVSSYV7vkYwnb4dEr2Q@mail.gmail.com>
Subject: [PATCH next] drbd: fix peer_device conf and rs_plan_s memory leak in drbd_create_device()
To: christoph.boehmwalder@linbit.com, philipp.reisner@linbit.com, 
	lars.ellenberg@linbit.com, axboe@kernel.dk
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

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
      drbd_create_peer_device_default_config+0x45/0x110
drivers/block/drbd/drbd_nl.c:4822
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
@@ -4662,7 +4662,7 @@ enum drbd_ret_code drbd_create_device(struct
drbd_adm_ctx *adm_ctx, unsigned int

  idr_remove(&connection->peer_devices, device->vnr);
  list_del(&peer_device->peer_devices);
- kfree(peer_device);
+ free_peer_device(peer_device);
  kref_put(&connection->kref, drbd_destroy_connection);
  }
  idr_remove(&resource->devices, vnr);
@@ -4679,7 +4679,7 @@ enum drbd_ret_code drbd_create_device(struct
drbd_adm_ctx *adm_ctx, unsigned int
 out_no_peer_device:
  list_for_each_entry_safe(peer_device, tmp_peer_device,
&peer_devices, peer_devices) {
  list_del(&peer_device->peer_devices);
- kfree(peer_device);
+ free_peer_device(peer_device);
  }

  __free_page(device->md_io.page);
diff --git a/drivers/block/drbd/drbd_nl.c b/drivers/block/drbd/drbd_nl.c
index 1e879a3f7..9db0e9f9d 100644
--- a/drivers/block/drbd/drbd_nl.c
+++ b/drivers/block/drbd/drbd_nl.c
@@ -4825,8 +4825,10 @@ int
drbd_create_peer_device_default_config(struct drbd_peer_device
*peer_device)

  drbd_set_peer_device_conf_defaults(conf);
  err = adjust_resync_fifo(peer_device, conf, NULL);
- if (err)
+ if (err) {
+ kfree(conf);
  return err;
+ }

  RCU_INIT_POINTER(peer_device->conf, conf);

-- 
2.47.0
