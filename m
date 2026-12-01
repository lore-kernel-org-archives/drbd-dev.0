Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796114324;
	b=FBAcH6UrGYOQFrhI1d0KIGg5i8+kjy0I6tzqh4zbt2o24reUGFJMQS8+RwWo2ucS2YJp
	 1NXZTXM6gaRsv5+gzx1zCbEcuSWKFxYL05d7mtcdHxXEG8qSb7bCX7h+u3PpMpNJdcHgx
	 +MVWtmMkjQsjHxDBnst3+yZE6dSNgN0R9h/zAU7+veN8aNFICNxhN0ObXjnm9psszfvTZ
	 r+y+DihSAaskeaJ6S0ENI9gYcKNxeaCkOIMQaROmOMMLXc6GpceYc6lXqE4W0qyoENQYG
	 YP+cFnud2JgyN4f1aRU9gJreG504/pbAnt/n1YNl2WxvAn25kF4+9024Mqrzlu8GDAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type:Content-Transfer-Encoding;
	bh=ZtcCxgfhUblQknG31wCCNZVzHFWuc33mgcHF64i5P98=;
	b=PsmWdUr/zn5DAeJtqp32xGH0VSdsePMNJf8Sa8O4+UTqSv5/I4B2pAOPolzUp5Rpg96k
	 yHfLjfidL5uPrSIv1dGmGb2gc0HEuJzN+NqIN9rBLT1jI+nQisU5OrtbcAijv6+FTX14s
	 heGcr58m2kfR9OimavXNiH9ARUwU0+lEli1ZciJkTPvpspNPxBdpSW//r7DAFyFaSOCVU
	 dLI/BnFk2+4Ymi4Ieb6sEPtXxcGfJ9aRGfVh3U2YMjsumo4ZdTzlbdBNtkkK42td+ORU+
	 xdd6S7zwYrWNTHcOQIB7/Bpe4uoAXFJQZ4Mz+dTirHl1pP4OfggaoxlQLmgFZFSEhyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ToB2kTq7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CF5B606A32D
	for <drbd-dev@lists.linux.dev>; Tue,  1 Dec 2026 08:38:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CF5B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ToB2kTq7
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso7092987a12.2
        for <drbd-dev@lists.linux.dev>; Tue, 01 Dec 2026 00:38:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796114323; cv=none;
        d=google.com; s=arc-20260327;
        b=bGir5SjcUg8eSrhvFzPDG4ewEDQowNE6iJyg1FSJ9o2nV4wKdV3llnVX03v8QAxxfM
         ELpX+zvps5ur33smkAVN4SH3OlDZy77UWQYuJAX4G2TO8LvyK6ztETqnEmjrfICTxF4s
         rniXnt8nw0IFQxqslGRsNwMvwX7J0jdsvCxSqtGPeKlqzH7Uu0AQFVFZGyAxDTH37mri
         HV+I45NK1m93/4t+DM6dfEmT06Gi+DI35fmqNp1Nfq+fvotBB64eVx/ppCEyc/gYPuDz
         CYIENRbwkzlyqsJCT394fn3HTblJSBSA6eNvZSHlcJYYwlEihzBwnyYrIY+8QhYwL500
         vloA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=ZtcCxgfhUblQknG31wCCNZVzHFWuc33mgcHF64i5P98=;
        fh=O8X7RHChltKW7AI2EDxYoHTSjGY71lClCZsOuWwWZMA=;
        b=tDaNS7jTUIVF9xuEXJdqT29Ui5ynWgrshor8o0SXPubSF7vALrk6plOPWAFcXI+CUG
         VBwv4QINOWDhxYxtV20LlOVTDfgkz5u8SYC5fcea3j3KyvvHEeHqOkMkVUpwN+Q4mn5N
         gNWahmtjTd3P3CMYSHA+HXEIofQNZlE9kskFbF9j7/7oLChoSJSxJepdMSB5838JEJwm
         mBxbqlyM0navfOBbQhkHbLB30+OWkq7TTkeygcE4GGcvPoFcRUkIVNheYyDZH/K32oNB
         4Cvd8ni6fZ3H56Hpzb5y2QsRYn1FPtc/SEeV0L5PZE3RyCFOkGl3rHcI59EncSa414t8
         cJ4w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796114323; x=1796719123; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZtcCxgfhUblQknG31wCCNZVzHFWuc33mgcHF64i5P98=;
        b=ToB2kTq7LGp11MtHFfQ5DM0Z0R8kpNlq5fosoqixDFOIbsHMsykZOJy2RGAfSyk0mu
         vIaQheRjOwHRaV/gUEE7hfqaQji2UZrOIzZEiX2htM/q2EiCvyt1JxsdKMAublfEZw4B
         rzwB7hefKCUEZ9rUPf67ScHsnbmDzfXqFgBuoBNFHg5Sa2B7D3hMCOuQbiXOzXB01WVg
         ZeHwT9/MFQsro6c5sNscSF2pd7qCsKdcAULYdbt2S/owPvnQZDQTHQNk0yBR2YgXlpeR
         48kGzvJtjS2vM0kt6NpLjb4o9vhQpoNo9lSvrxvstS75Mj1tkto7UspHeWgH0c3H6frz
         sVTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114323; x=1796719123;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZtcCxgfhUblQknG31wCCNZVzHFWuc33mgcHF64i5P98=;
        b=vqXUnUXafwo47mj8ZEEr04IhRyYXIjLFQyKcYvxiW9vgEA7XY16DxqDAc2J42NQZHw
         n7fa/261mfhU5M+KpRYC7plW5Bs/AvZpbi+IqAt6XuiocFkcR+z06aWbpINR0kMG5S3/
         vpWG/JK1Yrm2B0dV7WbgLUV7Ug5u3d1UbKuogn+eI0C537ZnmedqPYYB0rLRRE3s6wvi
         SIOAKnCbSCYw4WMKQNXNinr/tLgVYTehF88FrG4bnHrEuSRaZ0WI9EwIxwFT3EgJZXtN
         VMbxdWX0fn/kGq+21NRHWKTcld7MkRrbIXxf5uFllM8vSAkMkEO09yIL5fYgTuQD2K0P
         CBqQ==
X-Forwarded-Encrypted: i=1; AL+hErHmyJDXdaFfulcmT36W4AW/rXjLSzdC86WBoVphrch61mJNesADjYad3XfvF43mlYMO0WIWybZXrQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z/WNpN54nDVd9nkD5tL0Od5XXKL1TjEpb0U01dEcDBtTjHWpz0r
	7tgfhaMQjtoZWkWeX/i2VMkaFu1Snd0YDDc2giZdbefJyHeCX89u4LiBmrK6c6X5mtmCHjqJqDi
	JOF18cH7o3s4i+rZ787joy/HQzjRNcD8=
X-Gm-Gg: AZFdTZc8HnHK16XM7CrRP6uJCgbGfA9eWfOvyqE1m0bluPsCxTnNj2FluNLz5Hu9Mbr
	rE6Rv06Giv23IFRmjaeJs6LtvHhgytdAJrSzUgwIy5hxcIvedbpcKqxgg6b5CEWOq/9a01BIK0f
	ipuu1bXPHBb6uMf8LpMTZAl3mD4D/sCxU8WiPkt5VqGHW1Q0e0MrPdMAAEqH18LasLqjPYqL/vu
	pqiKknQw4XDcoDiiCpG7SDu7labnvSr3IR/HZ7vJIyl5pL6gW3X31Oz9Ty5mP5gfR9hS+f8ejwU
	IK58ywJ7EckoQD3jL/ukc13HEKh+9oCFkFnT1in+AMnSCiv/SFO6RKf7eVjy7fpa+g5GthOTV9D
	ohq6J9rJk2SzUOxjEg3kwODEmIC216GaqNqNWPeirGY7FCopuPGwa0er7qpU=
X-Received: by 2002:a05:6402:1ec9:b0:6ba:649a:34c1 with SMTP id
 4fb4d7f45d1cf-6ba649a35eamr23334179a12.35.1796114322344; Tue, 01 Dec 2026
 00:38:42 -0800 (PST)
X-Mailing-List: drbd-dev@lists.linux.dev
List-Id: <drbd-dev.lists.linux.dev>
List-Post: <mailto:drbd-dev@lists.linux.dev>
List-Help: <mailto:drbd-dev+help@lists.linux.dev>
List-Subscribe: <mailto:drbd-dev+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:drbd-dev+unsubscribe@lists.linux.dev>
List-Owner: <mailto:drbd-dev+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Anton Gavriliuk <antosha20xx@gmail.com>
Date: Tue, 1 Dec 2026 10:38:29 +0200
X-Gm-Features: Aa3M54ptJsPkoDpyQ6zRBGHieFPU0JoTBLVSuTQT77ApNI7WTH5L-usddL-fUig
Message-ID: <CAAiJnjo+how_Znv+YBVEQbSQ79iMZMvNBxziE8hhNFMbk_ZrMA@mail.gmail.com>
Subject: DRBD 9.3.5: False FullSync ("AL disabled at crash") after promote
 without write I/O followed by hard reset (even with al-updates yes)
To: Philipp Reisner <philipp.reisner@linbit.com>, Lars Ellenberg <lars.ellenberg@linbit.com>, 
	=?UTF-8?Q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>, 
	drbd-dev@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello

Environment:
=E2=80=A2 DRBD version: 9.3.5 (transport: rdma2, protocol C)
=E2=80=A2 OS / Kernel: Rocky Linux 10.3 / 6.12.0-264.21.1.el10_3.x86_64
=E2=80=A2 Cluster stack: Pacemaker 3.0.3 / Corosync 3.1.10 with
crm-fence-peer.9.sh and IPMI/iLO STONITH
=E2=80=A2 Workload: Idle LIO iSCSI target (iSCSILogicalUnit / iblock backen=
d,
no active initiators)

DRBD resource configuration:

[root@memverge ~]# cat /etc/drbd.d/ha-iscsi.res|grep -v "#"
resource ha-iscsi {

options {
      auto-promote no;
        }

handlers {
      fence-peer "/usr/lib/drbd/crm-fence-peer.9.sh";
      unfence-peer "/usr/lib/drbd/crm-unfence-peer.9.sh";
    }

disk {
        al-updates yes;
        c-plan-ahead 0;
        resync-rate 8G;
        c-max-rate 0;
        c-min-rate 0;
        al-extents 6007;
        c-fill-target 256M;
     }

  volume 3 {
    device      /dev/drbd3;
    disk
/dev/mapper/object_block_nfs_vg-ha_block_exports_lv_with_vdo_1x8;
    meta-disk   internal;
  }
  volume 4 {
    device      /dev/drbd4;
    disk        /dev/mapper/object_block_nfs_vg-ha_block_exports_lv_without=
_vdo;
    meta-disk   internal;
  }

  on memverge {
    node-id   27;
  }
  on memverge2 {
    node-id   28;
  }

net
    {
        transport rdma2;
        protocol  C;
        sndbuf-size 11796480;
        rcvbuf-size 11796480;
        max-buffers 128K;
        max-epoch-size 20000;
        fencing resource-and-stonith;
        verify-alg crc32c;
        after-sb-0pri disconnect;
        after-sb-1pri discard-secondary;
        after-sb-2pri disconnect;
        ko-count 21;
    }

connection
    {
        path
        {
            host memverge address 192.168.0.6:7901;
            host memverge2 address 192.168.0.8:7901;
        }
        path
        {
            host memverge address 1.1.1.6:7901;
            host memverge2 address 1.1.1.8:7901;
        }
    }

}
[root@memverge ~]#


Summary:
When an established Secondary node disables local AL updates
(disabling local AL-updates (optimization)), is promoted to Primary,
receives zero write I/O (leaving gen-obligation in ARMED (promoted)
state), and undergoes a hard reset (IPMI/iLO reset), the on-disk
metadata superblock retains the AL disabled flag. Upon reboot and
reattach, DRBD triggers an unnecessary FullSync (AL disabled at crash:
all blocks out of sync), despite zero writes occurring while the node
was Primary.
Explicitly setting al-updates yes; in the disk section does not
prevent this: the secondary optimization still disables AL updates on
disk, and promoting without write I/O still fails to trigger
drbd_md_sync() prior to the crash.


Steps to Reproduce:
1. Configure a 2-node DRBD 9.3.5 resource (ha-iscsi) in
Primary/Secondary state, established and UpToDate (with or without
al-updates yes; in disk {} section).
2. Confirm the Secondary node logs: disabling local AL-updates (optimizatio=
n).
3. Promote the Secondary node to Primary and open the block device
read-write (open:yes) without issuing any write I/O (e.g., starting an
idle LIO iblock LUN).
=E2=80=A2 The promoted node logs gen-obligation: NONE -> ARMED(promoted) an=
d
never transitions to MINTING/DISCHARGED or calls drbd_md_sync().
4. Hard-reset the active Primary node via IPMI/iLO.
5. Let STONITH complete and the surviving peer promote to Primary.
6. Boot the reset node and reattach the DRBD resource.


Suggested behavior:
Upon promotion to Primary (or when re-enabling local AL updates in
memory), on-disk metadata should be synced (drbd_md_sync()) so the AL
disabled flag is cleared on disk even without subsequent write I/O.
Reattaching after a hard reset should result in a 0 KB resync.


Actual Behavior:
Instead of a 0 KB resync, the reset node reads the stale on-disk
metadata flag upon boot and initiates a full resync of the entire
volumes:

# 1. Previous resync finished on memverge2 (Secondary):
drbd ha-iscsi/3 drbd3 memverge2: repl( SyncTarget -> Established )
[resync-finished]
drbd ha-iscsi/3 drbd3: Disabling local AL-updates (optimization)

# 2. memverge2 promoted to Primary (idle LIO LUNs started, 0 write
I/O), then hard-reset via iLO.

# 3. memverge2 boots and reattaches the volume:
drbd ha-iscsi/3 drbd3: was UpToDate, new region assumed zeroed
drbd ha-iscsi/3 drbd3: size =3D 7450 GB (7812263048 KB)
drbd ha-iscsi/3 drbd3: AL disabled at crash: all blocks out of sync
(aka FullSync)
drbd ha-iscsi/3 drbd3: Suspended AL updates
drbd ha-iscsi/3 drbd3: Enabling local AL-updates
drbd ha-iscsi/3 drbd3: disk( Attaching -> Consistent ) [attach]

# 4. Surviving node (memverge) logs on reconnect, triggering FullSync
on memverge2:
drbd ha-iscsi/3 drbd3 memverge2: drbd_sync_handshake:
drbd ha-iscsi/3 drbd3 memverge2: self
38BDB24E1F4E6458:0000000000000000:4B45E8AEEB217670:D1F44...
drbd ha-iscsi/3 drbd3 memverge2: peer
38BDB24E1F4E6458:0000000000000000:C00D58B71A2875AE:80713...
drbd ha-iscsi/3 drbd3 memverge2: uuid_compare()=3Dsource-if-both-failed
by rule=3Dreconnected
drbd ha-iscsi/3 drbd3 memverge2: strategy =3D source-use-bitmap due to
disk states. (UpToDate/Consistent)
...
drbd ha-iscsi/3 drbd3 memverge: Began resync as SyncTarget (will sync
7812263048 KB [1953065762 bits set])


Additional observation (comparison with XFS resource ha-nfs):
On the same cluster with an identical DRBD configuration, a resource
hosting XFS (ha-nfs) is unaffected by the same failover + hard-reset
sequence because mounting XFS immediately issues journal write I/O
upon promotion, advancing gen-obligation (ARMED -> MINTING ->
DISCHARGED) and triggering md_sync_timer (drbd_md_sync()), which
clears the on-disk AL disabled flag before the crash.

Anton
