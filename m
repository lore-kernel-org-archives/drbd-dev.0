Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796600398;
	b=HH+72gZI9Mw2zN/gPHEdJEhyyXm4JdvJD0tTou3yvhQVLaBX2eQdKt4cGkp3iynqq62x
	 fgcNXrD2PiLfQT6WgOqinYAsnTyuUNmacGSM7Km2V/mmPV49eSHO4wuDG3r2bZSxCkdfg
	 qidDlcq0Wrn5mOlwkAURWUIEIE6Nu7xLvRGn+n2y6XKzSIQWSi2Kuk6I5OPgnNWw2KG0X
	 EXgns7/c3EoWWrhW2VU2CPHicKi/9zkSnmfnPZgzVtTQ2VYz9iYHY1L8EmL96S4+HX1bf
	 8aHqkc62KyLC2y6pP+n0pQwLdcknk8dPxdgKPYkQNtBMO+Lvm/GVKIllIcLTfa5pbAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796600398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=jSktlNSabOFTde557bn7gPpS3UAsNJINOi7TnGKiOII=;
	b=sz0lgkQIXnNvpq8LZ5FujmrzEMuxUxMZHLCJV8RcS+WH6IN11I2douL02mj/ilVgghRc
	 mL3u0swtr8Hj+E/CTX++eHKv/0xi3vQGhyX70ecxXaOwg/PGhlVpNMpTG8LZr7AGKsI4+
	 XF3ByLCPahMLf8HNJZFlYffs9JxPUlQuyEZkXj3p7i1k5Xjwjx3qpLM2UaW68rurFh5P/
	 jQFTkoLtwgpKQYLHTjjZb4Ie468orMqi5BtfET60OhNAQJKv0l/fwYIcLdQzinphkp9Ab
	 +zUvnFvNqM4tvZHJbb+W8vyWhjbrwcY8CWuPZNSP1ixK/0KZlhPuXryMDngOP0UUT7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=OmJo0yFb;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 057E6606A333
	for <drbd-dev@lists.linux.dev>; Sun,  6 Dec 2026 23:39:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 057E6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=OmJo0yFb
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a42b34e930so2363938f8f.2
        for <drbd-dev@lists.linux.dev>; Sun, 06 Dec 2026 15:39:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1796600396; x=1797205196; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jSktlNSabOFTde557bn7gPpS3UAsNJINOi7TnGKiOII=;
        b=OmJo0yFb77K2kUexnFwa5H2WPBWn5ZcW9rvAci3c0wunKVfkfxG3egX5K3dW5vT7gc
         X98lMuat4CS9WxkDAeke2myXbc0UbUQzw0owmMpIDriS2K/fnZ9c+4bRnKozMmelQ818
         0zik2FplHUUCK4yqvnYqQFAy/BmJvBht9DXpQZurPETWVZFU7mpF/Kc46WeDH4FV2+sc
         TGL1b1klEFdw5P4DgJO7CD59rEEIZos0CLu0iU+GHgoPmUkuyfcy6lB++g0qxJNzrK86
         LQLvx4AdeKhwWVBhcLOgih9KqMeMx6woTlujw1xEsKWrOltBLijq3RvIAl24ZOIWmaXi
         /mog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796600396; x=1797205196;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jSktlNSabOFTde557bn7gPpS3UAsNJINOi7TnGKiOII=;
        b=gjdoYgpUCytNeuwHqBdLTPaF/IELiu5FfnCFB5PSfeeJcs4fmSw8w8G/vtEzYF+S6y
         0yqBq+FGvS8wqyHbC2A22reSWazyZbneE3lK2UWRhHw1banIygCblErSSVL9ysjbiJrA
         TeQcU4zwk/Oto1YFKYV8HvLiCQ7LqMBzCdIBrR+TiPiI7uRjOgDW9wcBW4gaJQRWF28t
         8giLawOGdxq+2R6cSZmz8MpuNFQ4X+PUdbrojIL7dC26yRsgYWvpGCYaG+HMc4M45Vma
         qc6sS6i3s7mBmZKDrgOkm3oQ0rw1SVCBd6VSVk9wlZC1B3ozOS45GRFCeG8vtxgTiNbG
         U8bw==
X-Gm-Message-State: AB4q+uFKdMilmHcSHYxdTKlWwJXbxjgVWGnHUERCACW2py08RKBbAH/3
	isKpmJSMP5cNMF3pRkdo6sYp9MLVyte9lWEhuPvYm3CSZS4aFDhdBVysnufXTYCSk1U=
X-Gm-Gg: AZFdTZfOBCp6GZo0ns3G4+4/CFNuGa9siUnV7XHghEhKJbZ9YiCn6QMlUQet2ik6FWj
	lzdWbw4FJyLdoOHNvDOSX88STX6MHtbYoDzydJ8erTNTY4wdfP9kyhblD3U31gDldq63Xga3f/t
	a2ql38FIp/Qye6IFUO+w7uI73v3PxW3hZgNY/qkSpI4IZGCWYsgXFcq4FInWJmFwiOnL6dfTtWZ
	PNDPIq/t1pbpbBrRy0v9PTxAD/2L8XtXBSd41tOtivEzYbkjhYwyAlhCWScuAuTayVkeP/PnvY2
	571ouT/f220qmkQJbr4u1JyUjEfVAqau6DRFf0J9b6YnZKJLnsVU+tS1K1ziv2tsBdWiM2WoiLv
	wo7PsePASZde1GylFbYbOZga8UigZw7waB+jmM8HGUVFp+NCJRyA1659CixicwUqw5NSecT4Pk2
	t8u165pJamdm9XX/4/NXQ2k+zlpdf1g9HLE936OFYs4+sehBrUiQVPpCHi01Z6gvYSUhZ5euE5O
	ovf/ZQ2cYdKU/hi8Jwd7OCJryy2SFACjpUOzUJ8o+zIxME4ghcK+aQmunwUYKA0DuOoXZvbXefP
	HtVk7dg+ZOYY7HDwaSc004n5kkQhLRz9P/zvuyVoQBOr5yrp2eyJxeT7q5aE82XjxaTNaAVzwQ=
	=
X-Received: by 2002:a05:6000:1a8c:b0:4a6:4ac6:d952 with SMTP id ffacd0b85a97d-4d1ea69e301mr18447929f8f.31.1796600396537;
        Sun, 06 Dec 2026 15:39:56 -0800 (PST)
Received: from linbit.com (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08a6fsm20390804f8f.56.2026.12.06.15.39.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:39:54 -0800 (PST)
From: =?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Philipp Reisner <philipp.reisner@linbit.com>,
	Lars Ellenberg <lars.ellenberg@linbit.com>,
	=?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Subject: [PATCH v5 03/21] drbd: introduce DRBD 9 on-disk metadata format
Date: Mon,  7 Dec 2026 00:39:23 +0100
Message-ID: <20261206233942.344522-4-christoph.boehmwalder@linbit.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261206233942.344522-1-christoph.boehmwalder@linbit.com>
References: <20261206233942.344522-1-christoph.boehmwalder@linbit.com>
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

