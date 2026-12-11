Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011521;
	b=oli+UIkGxy82WeWltVutOWaZ/4efe0nNet/p8aBUSwvgMvNXTHsu3bb5nluktgJU+2Xt
	 xs7CHO4TFhneflbjf0X/dUZO6hG0f6VoXXb25hx/Fa5Hndmd00ogsstHcI+b48K5WX6Sw
	 H9cb2+Ggyyf34YxbNhoprcZYn+fQmsCfXwCqCg4sX4wKtKNqhhalxSpPB9jquMCQbe+dk
	 yTFx4g40VUoEPOp+uLZMrurln/B4gTNQtTZYo2rFYjpRGTZBgrxKOvD37rcgFJQD64IFj
	 yqfu3j6auMoYUrLCJpVI734zd0kjjxwiuDAImK2Hj7gRVfYlgXg0lidvGCVIUcUYocg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011521;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=REjAeEspMtDc40GCaEcyl3sGJEztG4QwhqoWl9Djp00=;
	b=J28nL7jCa3t4VVerb9Yl0BoJ9bMTOrUdejS/J59kY7livvdbEG3D9bbRK6KtpoZHR5oc
	 x+g/U1nHS3VCj3Ijzd8+UkqRlj57gCZeziw5nYM7oVXXgnSYEeTLatgZDC1oC0ytTHZ8g
	 GeARaa35uqCtKnEaEWe6n/gkTMVHI3ymiWXxSkG4JW7dwbAQWR1DfPqwfjEG843QWLHku
	 4XdzaH97Vlhk/7f7ITw3np0EG+f56Zobn8RfiNMWI/BPbipGSHEenAQ0s8PRsMFYYqVry
	 qoZHcnQWl5laevOaaZcthiypcKeYHFJVDYPCz0qRFVQfPi8Df3RB7DheBmIeH7/WVNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=ID+lC9I+;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CB4460A2611
	for <drbd-dev@lists.linux.dev>; Fri, 11 Dec 2026 17:52:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CB4460A2611
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=ID+lC9I+
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so11091885e9.2
        for <drbd-dev@lists.linux.dev>; Fri, 11 Dec 2026 09:52:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1797011519; x=1797616319; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=REjAeEspMtDc40GCaEcyl3sGJEztG4QwhqoWl9Djp00=;
        b=ID+lC9I+ZPFSI9bIi6hjrGbTPN8PNjOAPXbe7I5tjSZwNZK0wqFIMyvAxcfO2jaYZq
         cgL4bCV4TXYcKRj5nmHv68xFtKDzLqEi85Ny3DIuoyFWzaZInulATlhHVI+8s7d5fG1s
         +SLtvh+FqT/HSMJN+1YVYiHHBj1i0/4epIvRbEu8K54zanrr0FALuP7Sh39NMExV1wya
         DK3YXRcxMd7YKzKKbEmsbSg0k98VgPOPmfsfpeiqHvU6ODwaIujjIdcxomELr7M1VPeF
         yT2tGtmO3hlRZj+4S81ty3alWJ74Erwlz0ZSCfoJhpxiEXEfdQMFHeGTtgIbyaSArz8T
         kOMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011519; x=1797616319;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=REjAeEspMtDc40GCaEcyl3sGJEztG4QwhqoWl9Djp00=;
        b=ys6gdzQJwk/xbtcZo8QO59QDJPp6Xx8p2zehFblXYPBizwLib9lBQiCdN1gYO4rdBJ
         ZxlwnCYtG8OHLIJIFPG4uOZ0yyim/BznvxRmHRhiCVWUCq6OAWZKi1tsw/NmLytRtBrI
         luhC4GHthiQBZSeiL+zHVA8GmANlqjLGcuR6oQDRtBIFDiNpH2D4fRPzSt+Rbv7f5HrA
         Uluc2C+ClQE75xIR0fEraXuOk+ZCwmF3zWR/9yB+Qo+5IKQkE1aaCufNbO0HONiJP196
         pyMVNZRRSLhnxnEsiG9v9OLg3UC+hOSigLfHJtLezrY7M/2CdEAk14FnsNlJYugbXpkO
         07QQ==
X-Gm-Message-State: APuU4Z+eV0dA6mLhYh6j88q3dFT6mmOHbm4+sYLHn03oAq9rVOVvWjFz
	jIqx5oTk4c8dte0AYhyNaU4wAc5YzJ5CsnGIAjR68/qOB2NL90LT7TnyptgFSesBo4g=
X-Gm-Gg: AZFdTZfOSbXD4KnEkO7oOm+vLJ0mYyoZVKuTp43zSjkAVJicddjQLiFAEjos19NhwfJ
	Uq9yNshsSNCbg3gdtCN4JrdzqYlxs6KgmFiyILB8aqJBPARqAnJsHKer69joTDzSdkTSvqS4xEu
	bPiCe6l4FiLXuwm4u6L/K/PWgYBLSxIjHndGIuzodH5ltdUPoqOXQ9OlSAUQGphh7ol0cDtCABU
	PgqCfRk/61W5sEQ75tZh9WBME+o4mbDAy1Cgm7GzB1uLfzjQms5DDC3P9hz7InR3107pPae0ZRj
	lJPiv4IN0galf8BliIK2CCvoyZc5EU8Irxw5AsSjB1+XMidbm0WgQXR2MGOjk/RvuSNQhO2pYyH
	fumqbpn5uTH+PLawkDlLnFS5uOwlkE51OyYYz/Oh4wjZJ086ooI7kjbz6peS9luf47MzQCNV7Md
	oWuhvfIkA2UcQdXnSCRLSMMXweKrX1ger+CX9BrnOGbE2wu9XkcRb2NPNEG6I4XfyPp6PEsk91R
	71zqcFgBnL9YAw1dE2GENbT2NMiygKN+gs34LXxvEC5eT8NXfcyDGi3+jI1WfUnlfSd+Do0VrG6
	x2Twrd67+uJAEwbDB137hFwDQOltzob92096grcbnXVMV/Vko/yltx7bDlOE5fRk7yFYcrLziQ=
	=
X-Received: by 2002:a05:600c:354b:b0:4bb:679a:86ee with SMTP id 5b1f17b1804b1-4bc27a4e4c5mr68819205e9.29.1797011519431;
        Fri, 11 Dec 2026 09:51:59 -0800 (PST)
Received: from linbit.com (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a781f4asm64871345e9.6.2026.12.11.09.51.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:51:58 -0800 (PST)
From: =?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Philipp Reisner <philipp.reisner@linbit.com>,
	Lars Ellenberg <lars.ellenberg@linbit.com>,
	=?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Subject: [PATCH v6 03/21] drbd: introduce DRBD 9 on-disk metadata format
Date: Fri, 11 Dec 2026 18:51:28 +0100
Message-ID: <20261211175147.688458-4-christoph.boehmwalder@linbit.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261211175147.688458-1-christoph.boehmwalder@linbit.com>
References: <20261211175147.688458-1-christoph.boehmwalder@linbit.com>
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

Add a new header that captures the DRBD 9 on-disk metadata layout,
enabling state tracking for multiple peers.
It includes the per-device superblock and per-peer slot structures
needed to track bitmap UUIDs and sync state for each peer.

Co-developed-by: Philipp Reisner <philipp.reisner@linbit.com>
Signed-off-by: Philipp Reisner <philipp.reisner@linbit.com>
Signed-off-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
Link: https://patch.msgid.link/20261206233942.344522-4-christoph.boehmwalder@linbit.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 drivers/block/drbd/drbd_meta_data.h | 163 ++++++++++++++++++++++++++++
 1 file changed, 163 insertions(+)
 create mode 100644 drivers/block/drbd/drbd_meta_data.h

diff --git a/drivers/block/drbd/drbd_meta_data.h b/drivers/block/drbd/drbd_meta_data.h
new file mode 100644
index 000000000000..06014d8c84a7
--- /dev/null
+++ b/drivers/block/drbd/drbd_meta_data.h
@@ -0,0 +1,163 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef DRBD_META_DATA_H
+#define DRBD_META_DATA_H
+
+#define be_u64 __be64
+#define be_s64 __be64
+#define be_u32 __be32
+#define be_s32 __be32
+#define be_u16 __be16
+
+/* how I came up with this magic?
+ * base64 decode "actlog==" ;)
+ */
+#define DRBD_AL_MAGIC 0x69cb65a2
+
+#define BM_BLOCK_SHIFT_4k	12			 /* 4k per bit */
+#define BM_BLOCK_SHIFT_MIN	BM_BLOCK_SHIFT_4k
+#define BM_BLOCK_SHIFT_MAX	20
+#define BM_BLOCK_SIZE_4k	4096
+#define BM_BLOCK_SIZE_MIN	(1<<BM_BLOCK_SHIFT_MIN)
+#define BM_BLOCK_SIZE_MAX	(1<<BM_BLOCK_SHIFT_MAX)
+
+struct peer_dev_md_on_disk_9 {
+	be_u64 bitmap_uuid;
+	be_u64 bitmap_dagtag;
+	be_u32 flags;
+	be_s32 bitmap_index;
+	be_u32 reserved_u32[2];
+} __packed;
+
+/* Changed block tracking: one bitmap slot, not owned by a peer, records every
+ * write to the backing device since the bookmark "id". Valid only with
+ * DRBD_MDFF_CBT in the features.
+ */
+struct cbt_bookmark_on_disk_9 {
+	be_u64 id;		/* the slot records changes since this bookmark */
+	be_u64 bitmap_uuid;	/* current UUID at cbt-start */
+	be_u64 bitmap_dagtag;	/* the Primary's dagtag at cbt-start */
+	be_s64 since;		/* time of cbt-start, seconds since the epoch */
+	be_u32 flags;		/* CBT_BOOKMARK_* */
+	be_s32 bitmap_index;
+} __packed;
+
+struct meta_data_on_disk_9 {
+	be_u64 effective_size;    /* last agreed size */
+	be_u64 current_uuid;
+	be_u64 members;		/* only if MDF_HAVE_MEMBERS_MASK is in the flags */
+	/* Feature flags. Values prefixed with "DRBD_MDFF".
+	 * Separate from "flags": Unknown features bits are cleared; unknown flags bits are kept.
+	 */
+	be_u64 features;
+	be_u64 reserved_u64[2];   /* to have the magic at the same position as in v07, and v08 */
+	be_u64 device_uuid;
+	be_u32 flags;             /* MDF */
+	be_u32 magic;
+	be_u32 md_size_sect;
+	be_u32 al_offset;         /* offset to this block */
+	be_u32 al_nr_extents;     /* important for restoring the AL */
+	be_u32 bm_offset;         /* offset to the bitmap, from here */
+	be_u32 bm_bytes_per_bit;  /* BM_BLOCK_SIZE */
+	be_u32 la_peer_max_bio_size;   /* last peer max_bio_size */
+	be_u32 bm_max_peers;
+	be_s32 node_id;
+
+	/* see al_tr_number_to_on_disk_sector() */
+	be_u32 al_stripes;
+	be_u32 al_stripe_size_4k;
+
+	be_u32 reserved_u32[2];
+
+	struct peer_dev_md_on_disk_9 peers[DRBD_PEERS_MAX];
+	be_u64 history_uuids[HISTORY_UUIDS];
+	struct cbt_bookmark_on_disk_9 cbt_bookmark;
+
+	unsigned char padding_start[0];
+	unsigned char padding_end[0] __attribute__((aligned(4096)));
+} __packed;
+
+/* Attention, these two are defined in drbd_int.h as well! */
+#define AL_UPDATES_PER_TRANSACTION 64
+#define AL_CONTEXT_PER_TRANSACTION 919
+
+enum al_transaction_types {
+	AL_TR_UPDATE = 0,
+	AL_TR_INITIALIZED = 0xffff
+};
+/* all fields on disc in big endian */
+struct __packed al_transaction_on_disk {
+	/* don't we all like magic */
+	be_u32	magic;
+
+	/* to identify the most recent transaction block
+	 * in the on disk ring buffer
+	 */
+	be_u32	tr_number;
+
+	/* checksum on the full 4k block, with this field set to 0. */
+	be_u32	crc32c;
+
+	/* type of transaction, special transaction types like:
+	 * purge-all, set-all-idle, set-all-active, ... to-be-defined
+	 * see also enum al_transaction_types
+	 */
+	be_u16	transaction_type;
+
+	/* we currently allow only a few thousand extents,
+	 * so 16bit will be enough for the slot number.
+	 */
+
+	/* how many updates in this transaction */
+	be_u16	n_updates;
+
+	/* maximum slot number, "al-extents" in drbd.conf speak.
+	 * Having this in each transaction should make reconfiguration
+	 * of that parameter easier.
+	 */
+	be_u16	context_size;
+
+	/* slot number the context starts with */
+	be_u16	context_start_slot_nr;
+
+	/* Some reserved bytes.  Expected usage is a 64bit counter of
+	 * sectors-written since device creation, and other data generation tag
+	 * supporting usage
+	 */
+	be_u32	__reserved[4];
+
+	/* --- 36 byte used --- */
+
+	/* Reserve space for up to AL_UPDATES_PER_TRANSACTION changes
+	 * in one transaction, then use the remaining byte in the 4k block for
+	 * context information.  "Flexible" number of updates per transaction
+	 * does not help, as we have to account for the case when all update
+	 * slots are used anyways, so it would only complicate code without
+	 * additional benefit.
+	 */
+	be_u16	update_slot_nr[AL_UPDATES_PER_TRANSACTION];
+
+	/* but the extent number is 32bit, which at an extent size of 4 MiB
+	 * allows to cover device sizes of up to 2**54 Byte (16 PiB)
+	 */
+	be_u32	update_extent_nr[AL_UPDATES_PER_TRANSACTION];
+
+	/* --- 420 bytes used (36 + 64*6) --- */
+
+	/* 4096 - 420 = 3676 = 919 * 4 */
+	be_u32	context[AL_CONTEXT_PER_TRANSACTION];
+};
+
+#define DRBD_AL_PMEM_MAGIC 0x6aa667a6 /* "al==pmem" */
+
+struct __packed al_on_pmem {
+	be_u32 magic;
+	be_u32 slots[];
+};
+
+#undef be_u64
+#undef be_s64
+#undef be_u32
+#undef be_s32
+#undef be_u16
+
+#endif
-- 
2.56.0

