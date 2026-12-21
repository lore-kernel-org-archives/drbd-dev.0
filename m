Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797863435;
	b=GBMrlV69zX7WOVw9wFLlQb/eVI/uJuuN/0172dNfDEGAFBgds+Wq3cPrDX4uzFL5YlGl
	 WhTi20t+covcnkhUOcS7+UWr2lLfMTRt9CkMMjOPdRcW7FYq5co2KXYvnQCNpznVWv6B3
	 4922lKfn7oyR8cfCdJ4/Nz+8a4v/K1NO9dT93MGc5qpFxvdIE5wd5jZlx41JAUVbGHdVx
	 mL6q4fR2YRaV5EiY37a+of1Grz0PQ/aHeQqcVD5WF9wK6ZTIL6wZGSmrQ/x5Gfyb466oy
	 wjh4bi781Vxu9PBcGwEptZmkbkYtd6cEx/U5R5topJWauUqboPM02iaknyrbV42ecWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797863435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=+8Mi95gbmFBnP6IGC4lcbGjvSBkoi1ufgSM4eauux0k=;
	b=QRPHKaH9oL8tCbRGD+B+DyCdsTZ+huoj9mGEIEtRvrdHxz2UkIAIFiq4bB9xQRuO3CwV
	 FLT1pAJ2AD62iw1Kbnb8Q+ZFU6MG4sE/FNe9UODdK5I0vKdE8l1B/E7vYY2sOpdTHsY6Z
	 tAXUYATNLM6CpMgjFIxc+PgjNacO9dFCx/vl4GaW2vBmPllLu3Ze3HZzouHzcORVdyYHc
	 Miy16I17PQrq2YNEkiCpB8/gE7gZNbgsQsI4P6/170ff1KLbeeBk1GEXN20LCibFjqmRC
	 gdMjqlBKTWusy8lkPXDO/5iF7dP+/TJa9X2cOZqIDA1+r+0U6FtIOBDTbDlSuHo0HLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KP4UWwOb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22726606A31A
	for <drbd-dev@lists.linux.dev>; Mon, 21 Dec 2026 14:30:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22726606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KP4UWwOb
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso307670a12.0
        for <drbd-dev@lists.linux.dev>; Mon, 21 Dec 2026 06:30:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797863433; cv=none;
        d=google.com; s=arc-20260327;
        b=Jus1QGnwgZBsDMKkh7lLqBTPKx9HLsTW+2doaWJP9a7ep2u6dA5muZZ/Uray9Ybx2W
         KifwUUrIssOeCrEQL7Qe7d/gjrALFEQ3rh6x0ViD7z3dbZ92633MJar5KYk3Ps1OUDZb
         Xb7kiQGF4iQ/Z7WNylzulwK549z+Ot7s/odPgrVNdPBvvg05+zHGUZQn540ihLATiqKW
         43ITWsvT+djjzhKL7CBeQs/yxOa/7PcKbANp0Hy6++l09G1sDQVzDafxGx31BGenU2OC
         eRe3AA50Y6ae05R0i6E5cVydkhIY8iNf18qG17CIvfjVbWxKXaNCXw3zfeJ5K4iGm1iI
         c/NA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=+8Mi95gbmFBnP6IGC4lcbGjvSBkoi1ufgSM4eauux0k=;
        fh=xEMsUKye58+ZFLq866WyO8eYHKzsKVzJhiHbdK+36Ro=;
        b=B3nOxm06ghHN4Pg6kGUFWsefp7m4QkVhaucQMCI780SrBdg4YMd+gp1GivF+YVGmkB
         zjel/0H9qmyJJcbBrsNaQ2fjZ8JWrF5whT21J8XzLSULV4PGvjNvNisq71/UZRHR27Vx
         zJchGkeccSmM4dpv6JM80RtjUxlmeNJgWRO9DYFOZLr6wXAmVdZX+8wnn5i9oAcmK148
         rhFSHLkQQOycIQKH22fpKg/xOEep2ySqbalpRavJq/xcZ+b1JiQk5OFIv6B+VJ+junH0
         YHBl43doLxA/p78SiRorq2mCAezEo7+6JMB9WAzsysmVkS9vkNAyAAouiTztiUayYCeY
         Tndw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797863433; x=1798468233; darn=lists.linux.dev;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+8Mi95gbmFBnP6IGC4lcbGjvSBkoi1ufgSM4eauux0k=;
        b=KP4UWwObGSK2VJl/D1agIh2ebX8ZWWsejFMUffkHR040dZ9kjXkH+a2yCHIDL6aACm
         6w1GfPpALYeoTgOsa/UOw0xH0zxERn4A+YVTrKZhDBZ/6nPQK4DdqMhnC86M07BK2cCq
         BRlFfMRY2gzMERNuQEKrZ8Mo0ucm/t5mbG43DjWVtmmNMFAN3L3mYyUQvy/Yeb2f5/WG
         h+AhrDPJuLxFDN2Db9M4lMRx4FrUaZk5EpGrATFsgR9JrHI9LGYYn2LACMD1JYScbz5l
         DgtCHRrd3/eIQ5gymypQKCjsCT0upTBvpu5SegFlNdTjDpqz22032IBdDeXRFVaAXkLW
         y0Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797863433; x=1798468233;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+8Mi95gbmFBnP6IGC4lcbGjvSBkoi1ufgSM4eauux0k=;
        b=GM9ZqQgJKr3oUoeIAP+hRBBcqs7wD3B7izE+VKQDneJ3dVaARuXVTUPD06O8fDnwEi
         eNm/ZXWKEEegwg/mE4koZJBOefFlmftGXvMMuuKDY1kXrsnU3IhvQEmXCfD/+bl4QF+K
         Lg+mKDjYy4apgwPblaw4b0S7WP8WvHlT/BLVHaqoONGOZ/Yk1K79FABToNa7+cr5XkK/
         KZDf82zTKwCaoOHUcDSLZ9QQRnwsip/oAFxWrzIrZNN9aqUTlVp8X1pD03plnkg2DT4U
         z82P2o0IAB+KHJCRXqXDk2hmxigpOFLGe7Ikrw4sO5X0SLk2JZvTUD9YbSyEWDTfr4Vw
         KQpg==
X-Forwarded-Encrypted: i=1; AL+hErGa44gJz3Lwk02n+TRqHvUt4zhvwmRj+HQl3B0TA9EBunTeDzJ8SsC/1MdyMG3l5WmY+5XBd+SPjA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFahxHvp2otemaBTsYkDy6M0nkvRCv9qGv0OuI0lCijEUVisHAY
	uZV1m63k96Vh3JoWtwzYnxNR+YT5xgRoDBGomBhImZZNF4EMUjR7EV5Tv2sH4Juu74NeD0DCZ4B
	I7sislmkMzRmC7XP9M2o74QR4wkC+lTk=
X-Gm-Gg: AZFdTZcmQZg3sOcEdaxRhylqsbpWyqlAK+QVuZDduDOO860R8Jh0nXezSltjQ0Pnida
	YtUbykN7Co1Uo4MPYVfWXpGcpxUyJyV/fUW3qKPNARJ2HoIyUM3/WNBab2xk6oKr8Kh+lgL1Cxk
	IsLmWVYe5dKB/l9qa2+u2lYRjSl4nhWghlHahDZWocToo/1s4Mwd+7HcKG3PCTKEMdYTMZ/Y+Su
	PaaIrQxtjff6VL5pwBhrsxno02j9K1i6mvERLGA+/PcPikh8PIk2HLSCpMhgJH+Dm9nihKqb2r2
	2b+Z1+98I+/oUfgXHuEZBglx5TmQDKvOPTk7hxOnud++52LEyXhPXEDXPaWye57e8W/BkMx5EBq
	s7mG2MfgnuKG8E8MycP+QRuVpTMDT00FhocJbAvYK8ByXN+f1zaih5CdviBY=
X-Received: by 2002:a17:906:9f8f:b0:c55:9199:b501 with SMTP id
 a640c23a62f3a-c59e0b5da01mr17331866b.0.1797863433046; Mon, 21 Dec 2026
 06:30:33 -0800 (PST)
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
Date: Mon, 21 Dec 2026 16:30:19 +0200
X-Gm-Features: Aa3M54rIvrHtjAqs1e-kbV2IMPtJFgmRdpwZuxDO8OUf8-yxsMEIwFnUr2l7WFo
Message-ID: <CAAiJnjo7LLMm=8GSOV9phGrBjEaox8x3H-Ot-457UwfRrU=aWg@mail.gmail.com>
Subject: [rdma2] Multi-path Online Verify hits PingAck timeout and path tx
 timeout under RoCEv2 CNP backpressure (DRBD 9.3.5)
To: Philipp Reisner <philipp.reisner@linbit.com>, Lars Ellenberg <lars.ellenberg@linbit.com>, 
	=?UTF-8?Q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>, 
	drbd-dev@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hello

I observed a reproducible connection drop (`PingAck did not arrive in
time`) during `drbdadm verify` over `transport rdma2` when two direct
point-to-point RoCEv2 paths are configured.

Environment
- Kernel: 6.12.0-264.27.1.el10_3.x86_64 (Alma Linux 10.3)
- DRBD: 9.3.5 (transport rdma2)
- NIC / HCA: Dual-port Mellanox/HPE ConnectX (`mlx5_core`, FW
16.35.8008), 1m passive DAC cables, MTU 9000, PCIe Gen3 x16, direct
point-to-point.
- Storage stack: NVMe -> LUKS2/AEAD -> MD RAID -> LVM / LVM-VDO -> DRBD.
- Relevant DRBD parameters:
  - `transport rdma2; protocol C; sndbuf-size 11796480; rcvbuf-size 11796480;`
  - `max-buffers 128K; max-epoch-size 20000; timeout 15; ping-timeout 10;`
  - `c-plan-ahead 20; c-fill-target 16M; resync-rate 8G; c-max-rate 0;`
  - Two paths per resource: `192.168.0.6 - 192.168.0.8` and `1.1.1.6 -
1.1.1.8` (`1440` `peer_rx_descs` per data QP = `2880` total).
  - The cluster is completely idle, so `drbdadm verify` the only workload.

Observed behavior
1. When `drbdadm verify` starts (even on a single linear non-VDO
volume), `rdma2` bursts `P_CSUM_RS_REQUEST` packets across both active
paths.
2. While the peer reads backing storage and computes checksums, the
receive queue on the second path (`1.1.1.6 - 1.1.1.8`) saturates,
triggering hardware RoCEv2 congestion control (`rp_cnp_handled` and
`roce_slow_restart_cnps` increment on `mlx5_1/1`, with zero physical,
CRC, or discard errors in `ethtool -S` / `rdma statistic`).
3. Under this CNP backpressure and exhausted `peer_rx_descs`,
`PingAck` is delayed past `ping-timeout 10` (1.0s). The kernel tears
down the entire resource connection, and queued WQEs on the second
path hit `tx timeout` during teardown:

```log
drbd ha-iscsi memverge2: PingAck did not arrive in time.
drbd ha-iscsi memverge2: conn( Connected -> NetworkFailure ) peer(
Secondary -> Unknown )
drbd ha-iscsi/4 drbd4 memverge2: Online Verify reached sector 16676408
drbd ha-iscsi memverge2: sock_recvmsg returned -4
drbd ha-iscsi rdma2:memverge2: dtr_post_tx_desc() failed -4
...
drbd ha-iscsi rdma2:memverge2: 1.1.1.6 - 1.1.1.8: tx timeout
```log

Removing the second path (1.1.1.6 - 1.1.1.8) and running `drbdadm
verify` over a single path eliminates both the PingAck timeout and tx
timeout under identical storage load.

Potential suggestions / ideas
1. Reserve credits / pace bulk traffic for keepalive stability:
Prevent bulk background workloads (Online Verify / Resync) from
exhausting 100% of peer_rx_descs on data QPs, or apply sender-side
pacing below a low-watermark threshold so P_PING / P_PING_ACK
exchanges are not starved under RoCEv2 CNP throttling.
2. Per-path degradation instead of full connection teardown: In a
multi-path rdma2 configuration, if a single path stalls or hits tx
timeout while the other path remains healthy, tear down/reconnect only
the affected path rather than dropping the entire connection and
invoking fence-peer.

Anton
