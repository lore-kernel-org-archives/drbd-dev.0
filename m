Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796600390;
	b=TFf0hJ/yLOjW3MV7IGnbJ9eHzaxiMSY4uem7cpvzkbIrHHC6MrSyPkGW2vnmDhTgXl7l
	 RTKzltElfzHdH2oOkyDJXH96LPw4eyMjcwan+vltpAuDs4yYTshsEW3azWXl/IwljnCCa
	 LA5z6bQuKHTe6Jk1+va+Mls0B1qNh4sqqIVbThKx/fAtFx4UAS+gPEYNCfHInK2Q3X7WQ
	 QZiy2XhLV/9sTUc8F2ayReV4v5lA54DBF+vDxo/2NzQgqez3qeT+4sUweAu4XlJtUZKvD
	 sf52REansnPn1wT6uTmVP+NCgADFT0GLVy+3FzU4QIB2mq6C/94px8HYe2Gb8P0I4tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796600390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=qDzqvDepmNtB13WQXm6L6mZNdb5g1nvLzQcQiNGDSf8=;
	b=TBT9UD/2f17nGZ0B/3FHShz1E7dMONo3oShGBbArLzHsIRpYJvamiGUhnECr4mD+RUCH
	 vgN4APm2LXV00ALCzkX9A3nYTHirPzC2bseQ27WqyJRt708Lpu+5KgKE+SvQI1FlLj6dk
	 n4G3xi1IfB/m5fN00k2eHrP0d63m9Prx+HViepPGNP/jvNbkJiecgihL9Ao1+MKv5rQuE
	 Y0Z5D6RKXykyjPsXwVpPXCmaH1kVEJmbGfebZX6yNTTQK/s+d4cZeeWPDAnNKVYqWRHNu
	 WzpfMNvBPkDFa+EWfLLDOgZVcrPwNRlSPzHx9gAZGL9Zcrg7ySRw6w3cGl/AouuUANQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=c7HV75lY;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DDEC606A324
	for <drbd-dev@lists.linux.dev>; Sun,  6 Dec 2026 23:39:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DDEC606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=c7HV75lY
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so23487075e9.2
        for <drbd-dev@lists.linux.dev>; Sun, 06 Dec 2026 15:39:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1796600388; x=1797205188; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qDzqvDepmNtB13WQXm6L6mZNdb5g1nvLzQcQiNGDSf8=;
        b=c7HV75lY6A4NsBr3ZDy9YPQXNAcWK32Lt1wcjtB72HBK/CVHrtgF9Qbp1RiDbZYYKf
         ibFvMlBP+SYAjsFrANNomzilWk0Y4v7AAkCA9ulLlSG8WfPeXL/v7DAW1mENo9Yq6VoX
         qpsLDgLSE1MnOzl2U4RkZ8y0YN38+R0diJyixhc9Ca0Oblq4XiZg8czIBLd2KwE1B1uK
         hhZgvVDVMyvj9uHJl1PrDdEfB9tuDbnGldfj4BNIr67MHI6rXNCVDIlAJSIaSBOY5/Sv
         CWIo7VkeOsRp8gKkv4OFOdMPzoFruS6IpkY3wA4crHg13RHd+Es9KcmzmKFADZbDFWlF
         HvSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796600388; x=1797205188;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qDzqvDepmNtB13WQXm6L6mZNdb5g1nvLzQcQiNGDSf8=;
        b=twfgmmWdzeb2/OsEGcZiRlYdZVTnE4DUmYnbcS96SmTeJcEXhpCxo0lZrW26QP7B9o
         /k1tQ3CdNgD620kH5Nx/uGT/q8TlqTycPdE1/Ch28PpS17SvJjSUBpA4nLjXGi9QU6Bc
         NiDlxrDJtTuWh06oJQWYtORnf9htbrXtiA2JVvoOf+tgFPVYyHEgWEXuoRO+1IJvOA+Z
         BPWhqoLADjbvYV1q+z4EDmM1+fkzpfN8CmX7o/OHAxagEzWmybVd/lvuBtYZF2jwD6Tb
         7K1ESd4Yzn+DwhhGNcr+gDnFcDlTeaoMjKLP9xRhLAbgXgNKuZ+mmsEhUtJkk7qbaPWS
         dBew==
X-Gm-Message-State: APuU4Z/DWMglTbOis9EKyUudD4Eng06a2qpIIpbkMx1182QF92KCMhry
	DGUqSMpDGwsS/xi33rqdPLXUp16lWOHG3lkFlFAdI6W5EcOZO16ZeSQ8nAf/4zqQAs4=
X-Gm-Gg: AZFdTZdWcn5iquhevpQBH0FznUq1BNCmb5PLa+afUbZ7JvFDiQi1BJUygOL0FdcZxML
	MORnj4f7Svd8m0Eq1ST3pNVW09nKklTWOalQs2BC1YT/5PSIn3T+kntDBPeuafcVRawewUllQ1/
	KsqGLvvVII0TlC12RF2t/qjX7piLnQqSbi0iTIP9RbwxuZzvl9k+y1as9SQlqQUFFtLb/oHO01j
	VCcINVDpmyq4YtVCqtQoF2DAxb/EcsZ6vqOA52oZV2vbdd19SeyU8C4mrCGG37Xeb+rHmcwXZtx
	VZzNKUOJjD7jmxq0mfbFhAX41kdOJvF/yNPTJio7605dHNWHzFMBrU/VT5Tje1DaLJXlcb3VvvS
	2oaEAXr27lSV8gRgSRvf3FkHmL3rR0pP4TwFw0alt9bAWayDIt9wsjxN6rwnJsJv9tEw6Wo7JCR
	ml5INF4hJUXtfhCw2EZfOfgfA4/nBjd0/Ll1zSVUhWuW8At3Ao0ZHSUS1am1SuCYtOzP8CDRH5K
	USbIzwDGNv6WX+pclHXRJfzJFaY8bm8R/OyUK8L61WTlj32CXLpPFHBOGVeK41+DWpIgB6I23ma
	cOOqU7D6LgYtKjiZK4FCXlQ7KgswoEy5Hvl7MDKGOMatRRvnjK08cOAb4MRWFrxHRCE2iWohrV4
	=
X-Received: by 2002:a05:600c:4f84:b0:4a7:9006:b176 with SMTP id 5b1f17b1804b1-4bbeb84cd78mr178674805e9.7.1796600387824;
        Sun, 06 Dec 2026 15:39:47 -0800 (PST)
Received: from linbit.com (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08a6fsm20390804f8f.56.2026.12.06.15.39.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:39:46 -0800 (PST)
From: =?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Philipp Reisner <philipp.reisner@linbit.com>,
	Lars Ellenberg <lars.ellenberg@linbit.com>,
	=?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>,
	Chuck Lever <cel@kernel.org>,
	kernel-tls-handshake@lists.linux.dev,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Dan Williams <djbw@kernel.org>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	nvdimm@lists.linux.dev,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	Donald Hunter <donald.hunter@gmail.com>
Subject: [PATCH v5 00/21] drbd: DRBD 9 rework
Date: Mon,  7 Dec 2026 00:39:20 +0100
Message-ID: <20261206233942.344522-1-christoph.boehmwalder@linbit.com>
X-Mailer: git-send-email 2.56.0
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

As discussed in [0], this is the DRBD 9 rework series, for
for-7.x/drbd and linux-next, and later the block tree.

The in-tree driver is DRBD 8.4. Development has continued out of tree
as DRBD 9 [1] for more than ten years, and the two have diverged a long
way. This series brings the in-tree driver up to DRBD 9: multi-peer
replication, a transport abstraction with a TCP transport, the new
state machine and meta-data format, and an optional DRBD 8.4
compatibility layer. The patches are grouped by topic. Some of them are
large, because they replace most of a file.

Existing userspace keeps working. The "drbd" generic netlink family is
still served at version 1, with its serialization and UAPI header
unchanged, so every released drbd-utils works with this driver. DRBD 9
utilities use a new family, "drbd2", specified in YNL under
Documentation/netlink/specs/. Both families map onto the same core:
version-1 clients see single-peer semantics, and drbd2 exposes the
multi-peer model.

Most of this code has shipped in DRBD 9 releases for years, so
automated reviews such as sashiko also report findings in it. We fix
those out of tree first, where each fix can get a proper review instead
of being rushed into the next revision, and they reach this series with
a later sync. Findings in code that is new with this series are fixed
here directly.

The RDMA and load-balancing TCP transports will follow as separate
series.

The series is based on for-7.5/block.

Thanks,
Christoph

[0] https://lore.kernel.org/linux-next/899e0337-9642-4ca6-9050-aeab14fa22ef@kernel.dk/
[1] https://github.com/LINBIT/drbd
[2] https://lore.kernel.org/linux-block/20261111083505.3998706-1-christoph.boehmwalder@linbit.com/
[3] https://lore.kernel.org/linux-block/20261126145257.592085-1-christoph.boehmwalder@linbit.com/

v4: https://lore.kernel.org/linux-block/20261125153511.3060599-1-christoph.boehmwalder@linbit.com/
v3: https://lore.kernel.org/linux-block/20261110162646.3028472-1-christoph.boehmwalder@linbit.com/
v2: https://lore.kernel.org/linux-block/20261006154607.3936501-1-christoph.boehmwalder@linbit.com/

Changes since v4:
- Fixed the warnings the kernel test robot reported for v4, and the
  problems the sashiko review found in code that is new with this
  series; sparse and smatch now report nothing for drivers/block/drbd/
- Rebased onto the current for-7.5/block. It now has four in-tree DRBD
  fixes [3], which this series replaces: DRBD 9 does not have the bugs
  they fix
- Synced with the current out-of-tree state

Changes since v3:
- Fixed the problems that the kernel test robot and the sashiko review
  found in v3 in code that is new with this series, mostly in the
  version-1 netlink compatibility layer and the drbd2 family: among
  others, string attributes longer than their buffer, the 8.4 peer slot
  and history UUIDs in 8.4 meta-data, the peer commands before the
  first connect, the resource-name filter of the drbd2 resource dump,
  and the notification error paths
- Fixed the link failures with NET_HANDSHAKE=n and with BLK_DEV_DRBD=y
  and DEV_DAX_PMEM=m: TLS for the TCP transport is now its own option,
  BLK_DEV_DRBD_TCP_TLS, which a new patch allows to enable
  NET_HANDSHAKE; the DAX meta-data code now depends on FS_DAX instead
  of the device-dax driver
- The link failure with CRYPTO=n is in the current in-tree DRBD as
  well; it is fixed by a separate patch [2]. This series applies with
  and without it
- Dropped drbd_transport_template.c, which did not compile and was not
  built
- Removed the userspace branches of the #ifdef __KERNEL__ blocks in
  the protocol and meta-data headers
- Fixed kernel-doc warnings
- Synced with the current out-of-tree state

Changes since v2:
- Rebased onto for-7.5/block; v2 no longer applied
- Kept the in-tree DRBD changes that went into v7.4: the explicit
  linux/umh.h include and the conversion to sk_set_nospace()
- Synced with the current out-of-tree state


Christoph Böhmwalder (21):
  drbd: mark as BROKEN during DRBD 9 rework
  drbd: extend wire protocol definitions for DRBD 9
  drbd: introduce DRBD 9 on-disk metadata format
  drbd: add transport layer abstraction
  drbd: add TCP transport implementation
  net/handshake: allow the DRBD TCP transport to enable NET_HANDSHAKE
  drbd: add DAX/PMEM support for metadata access
  drbd: add optional compatibility layer for DRBD 8.4
  drbd: add application/resync IO synchronization documentation
  drbd: rework sender for DRBD 9 multi-peer
  drbd: replace per-device state model with multi-peer data structures
  drbd: rewrite state machine for DRBD 9 multi-peer clusters
  drbd: rework activity log and bitmap for multi-peer replication
  drbd: rework request processing for DRBD 9 multi-peer IO
  drbd: rework module core for DRBD 9 transport and multi-peer
  drbd: rework receiver for DRBD 9 transport and multi-peer protocol
  drbd: rework the netlink core for DRBD 9
  drbd: serve the "drbd" genl family at version 1 for existing userspace
  drbd: add the "drbd2" genl family
  drbd: update monitoring interfaces for multi-peer topology
  drbd: remove BROKEN for DRBD

 .../application-resync-synchronization.rst    |   208 +
 .../admin-guide/blockdev/drbd/index.rst       |     1 +
 Documentation/netlink/specs/drbd2.yaml        |  2605 +++
 drivers/block/drbd/Kconfig                    |    63 +
 drivers/block/drbd/Makefile                   |     9 +-
 drivers/block/drbd/drbd2_nl_gen.c             |   811 +
 drivers/block/drbd/drbd2_nl_gen.h             |   113 +
 drivers/block/drbd/drbd_actlog.c              |  1515 +-
 drivers/block/drbd/drbd_bitmap.c              |  2144 +-
 drivers/block/drbd/drbd_config.h              |    46 +-
 drivers/block/drbd/drbd_dax_pmem.c            |   175 +
 drivers/block/drbd/drbd_dax_pmem.h            |    43 +
 drivers/block/drbd/drbd_debugfs.c             |  1767 +-
 drivers/block/drbd/drbd_debugfs.h             |     2 +
 drivers/block/drbd/drbd_int.h                 |  4111 +++-
 drivers/block/drbd/drbd_interval.c            |    39 +-
 drivers/block/drbd/drbd_interval.h            |   130 +-
 drivers/block/drbd/drbd_legacy_84.c           |   653 +
 drivers/block/drbd/drbd_legacy_84.h           |   129 +
 drivers/block/drbd/drbd_main.c                |  7198 +++++--
 drivers/block/drbd/drbd_meta_data.h           |   163 +
 drivers/block/drbd/drbd_nl.c                  | 10435 ++++++---
 drivers/block/drbd/drbd_nl.h                  |   416 +
 drivers/block/drbd/drbd_nl_84.c               |  4066 ++++
 drivers/block/drbd/drbd_nl_defaults.c         |   168 +
 drivers/block/drbd/drbd_nl_drbd2.c            |  2675 +++
 drivers/block/drbd/drbd_nl_types.h            |   402 +
 drivers/block/drbd/drbd_polymorph_printk.h    |    42 +-
 drivers/block/drbd/drbd_proc.c                |   327 +-
 drivers/block/drbd/drbd_protocol.h            |   621 +-
 drivers/block/drbd/drbd_receiver.c            | 17987 ++++++++++++----
 drivers/block/drbd/drbd_req.c                 |  3248 ++-
 drivers/block/drbd/drbd_req.h                 |   343 +-
 drivers/block/drbd/drbd_sender.c              |  4663 ++--
 drivers/block/drbd/drbd_state.c               |  9262 ++++++--
 drivers/block/drbd/drbd_state.h               |   338 +-
 drivers/block/drbd/drbd_state_change.h        |    80 +-
 drivers/block/drbd/drbd_strings.c             |   103 +-
 drivers/block/drbd/drbd_strings.h             |     4 +-
 drivers/block/drbd/drbd_transport.c           |   550 +
 drivers/block/drbd/drbd_transport.h           |   526 +
 drivers/block/drbd/drbd_transport_tcp.c       |  1828 ++
 drivers/block/drbd/drbd_vli.h                 |     6 +-
 include/uapi/linux/drbd.h                     |   305 +-
 include/uapi/linux/drbd2.h                    |  1039 +
 include/uapi/linux/drbd_limits.h              |   138 +-
 net/Kconfig                                   |     2 +-
 47 files changed, 64273 insertions(+), 17226 deletions(-)
 create mode 100644 Documentation/admin-guide/blockdev/drbd/application-resync-synchronization.rst
 create mode 100644 Documentation/netlink/specs/drbd2.yaml
 create mode 100644 drivers/block/drbd/drbd2_nl_gen.c
 create mode 100644 drivers/block/drbd/drbd2_nl_gen.h
 create mode 100644 drivers/block/drbd/drbd_dax_pmem.c
 create mode 100644 drivers/block/drbd/drbd_dax_pmem.h
 create mode 100644 drivers/block/drbd/drbd_legacy_84.c
 create mode 100644 drivers/block/drbd/drbd_legacy_84.h
 create mode 100644 drivers/block/drbd/drbd_meta_data.h
 create mode 100644 drivers/block/drbd/drbd_nl.h
 create mode 100644 drivers/block/drbd/drbd_nl_84.c
 create mode 100644 drivers/block/drbd/drbd_nl_defaults.c
 create mode 100644 drivers/block/drbd/drbd_nl_drbd2.c
 create mode 100644 drivers/block/drbd/drbd_nl_types.h
 create mode 100644 drivers/block/drbd/drbd_transport.c
 create mode 100644 drivers/block/drbd/drbd_transport.h
 create mode 100644 drivers/block/drbd/drbd_transport_tcp.c
 create mode 100644 include/uapi/linux/drbd2.h


base-commit: 6a810e54342ffe3efe6c6d55c584a4c6244a087c
-- 
2.56.0

