Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663226;
	b=THrm6sScqxE47zDkyWR/+WhI0u3m8NLvdNiAXnMBiRyC4R8XkqJwAwDCX2aO5U3H21yY
	 KaLgMUWHzegS0rS33QmHOUjf6KDltbQ8SVHShNoWx1yPj2JlIMI1EmaYntxG0SuKrVdQw
	 uHjxOkVGsYCDaDZ17akdAbHAlJ+CT1ELd3Hcmc6ugs3e41v2gdwfiE4anOeTNMVZ3+YWn
	 UjePQsaI6UK4eySKjsHnUx9lpYMAALM7tpW68OCmXNg1Ix6qPL+T2ESaNMa2u4R9m/LgD
	 RHCce54gNo03A9Dsi/hylnIrMrtZNTbOtDvc/So3cWaOvT/+w6d4oQp2ldxW6EHcPgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=8dR7yYMqmYwX7bvbqisbMyxkBweTcRea/1PnBXHTnec=;
	b=Aw/4sY6s+/5M3m8Yb+xy6NSDGPYTExqJsje8LssjcjSH/DZvZQmTpRNxJ/T6XmqLEiP2
	 J13sb5HNOw//q24IGRGPtpLgnre+614ksqbgveLW5jm9ibS5QunhYbhkCeBGc2hVDousk
	 iQ5s2fo3RZNJHT/sSHvvlo/LyENi20ccs+0BFPwCztpcHmhorPUDtHptOy+yexxtzSWSf
	 le19XnBqvz4cNT2nJgtPrH4d2sdwdIXv/RiUy68KAsvdJAOc2LIk83x2ww+Qc1Ie270pr
	 B8ZnEiT0A6HZUgrGDiMNDY3rl9IMhFgYTJr2uqKYWDZ5zoqiC++ff6E/+F9+0/9Pcgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=MSpf+vYo;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57D31606A326
	for <drbd-dev@lists.linux.dev>; Mon,  7 Dec 2026 17:07:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57D31606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=MSpf+vYo
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3869f03af6aso48941eec.1
        for <drbd-dev@lists.linux.dev>; Mon, 07 Dec 2026 09:07:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796663224; x=1797268024; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8dR7yYMqmYwX7bvbqisbMyxkBweTcRea/1PnBXHTnec=;
        b=MSpf+vYoWFpjWajj+tYCQht/k+WGyCeAZEPuWzv3Mk7o2hJiLwz12f0EDdTT/xRzeL
         KLBaKmyD5Ypt8/joA7/bQciUoCu06jdLx/2U0zbDCzq702/w5efkae8ALyETDJwhOxzm
         ZMHSjOVFvvZAn8vy8Y24W0DldphaOeWJ17Sz/fiRJ6A3RNoB/AO/D6/DFqhms+i3agsz
         sMbxTVQTc9iTQ4rrcnzpOnJ1pj+VZHkIB8vEc1/IROocaG9IlUk8qK6b5IUlESy9KTRI
         3WXoQVhMxEpGO3omANpfT+1rzouMte31YzHP3iWA6H+ZTuStn3xlsMHK8TXqE5F4iRMR
         7wSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663224; x=1797268024;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8dR7yYMqmYwX7bvbqisbMyxkBweTcRea/1PnBXHTnec=;
        b=cQ1PY5xqY5Jbdg+LYkkWqyhExQ0z6JUiUuj5aOMzwbqAl1xwFlBOVIBOuCKF1R2twJ
         aGhsvOu5Kz2lLmUInT7PztS6VKUfz/Qjgc9rbiPQtxAAcZhcaVN2V0CdX+kfuqXvP5DE
         JzvVRfiCoKhLjTcmJgCZakAma2ETDVk6B/QsaS8cVKhv1YD3iH++pN6IJPnafRxqDHJ/
         9X15lZyxb8MP3o6MDYge9GEB6RXdSpIi+w8xS1x3/U1MvjBTVFeFUEHwA9K9GAg6A6tQ
         i6tjQcocydJRFlELGlEwM5WtJNjyZZJTzC/ZjMsgQGNTRELaLJnl8U4f6jgd8NMGEzYK
         /6fA==
X-Gm-Message-State: AB4q+uHXhba8cJp8C1IP4RD8MAtCTmDX5JQcR23E4yNsj3Fm6ckT/i+C
	3KDB6QfNSWXL3dUr687riPXbfO/0rTCEtsa1kMTcksWQ1p/PKJVQtce9RkEMDt0cJwA=
X-Gm-Gg: AZFdTZc7gjOfkUCJscfqo4G25dQGALrSNa9boIrYFTD4DRyo+4AiVAADO6i3J+GNJM2
	tEwpVI0F0+6G7dniKoIL8qe8MTfxPcBqCeigfKi54V/oW5oUJOre2RCmuxLg7u/H2rd1gKE6Lgm
	4EiRSd3dELpn4Y084MzpIeJPKotBAZQwy2rntU+tzo7YxOPwKvvPDJ8SHwE9PTBQ0M4USCM96rd
	eYYQx0bWlwad2j88RQKDKpKyq179F+fXgJFbYajy66/Ny1fW+kGFCtQZiYlaALapEmDQxnOsPUV
	4DP/YHesjC/iijTwBwAMd4XBoC0taiztF6y+WfvB49qjd/NFbPYYOCztc/+FXpKOZVr3pAmq+6z
	U5+VjUQvsao7vgXkJGzIgbR6MFzyhHhEblytW8nx6IOG/2chSsbxCYCH0ZWMaBY5ASQ8J7ToYWB
	7dE2eFHU+ZCQXlWb+mLOj2ynd/XZYMasDHKjg5RL8Hf81J/otSTxm03AbE0RBiFaYOLbAtj7sne
	EcYEI6bmfZ/l2C4KVw7x3nkN1mSyJoPEmMr2eKpxW9MCkT1DIlz5nUMrdt+5f1CgACglbT8ljxD
	yEiZBR9hHBiNjuwKc4K5MPAO1tQ+CgTeDFib85T09tBt7xm/+ZQTXYw7xs+dQyHi52b1NBfhzP7
	4ZEg0lUKTlyDKX6H4Wql40e4OBzyrN7YY4nqPwaAOyl6Asv5X
X-Received: by 2002:a05:693c:220a:10b0:386:bd8:7abb with SMTP id 5a478bee46e88-389abf1c684mr71733eec.11.1796663224201;
        Mon, 07 Dec 2026 09:07:04 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm43660754eec.12.2026.12.07.09.07.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:07:03 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Philipp Reisner <philipp.reisner@linbit.com>, 
 Lars Ellenberg <lars.ellenberg@linbit.com>, Chuck Lever <cel@kernel.org>, 
 kernel-tls-handshake@lists.linux.dev, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, 
 Dan Williams <djbw@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>, 
 Dave Jiang <dave.jiang@intel.com>, 
 Alison Schofield <alison.schofield@intel.com>, nvdimm@lists.linux.dev, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org, 
 Donald Hunter <donald.hunter@gmail.com>
In-Reply-To: <20261206233942.344522-1-christoph.boehmwalder@linbit.com>
References: <20261206233942.344522-1-christoph.boehmwalder@linbit.com>
Subject: Re: [PATCH v5 00/21] drbd: DRBD 9 rework
Message-Id: <179666322281.13885.3137418719651229732.b4-ty@b4>
Date: Mon, 07 Dec 2026 10:07:02 -0700
X-Mailing-List: drbd-dev@lists.linux.dev
List-Id: <drbd-dev.lists.linux.dev>
List-Post: <mailto:drbd-dev@lists.linux.dev>
List-Help: <mailto:drbd-dev+help@lists.linux.dev>
List-Subscribe: <mailto:drbd-dev+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:drbd-dev+unsubscribe@lists.linux.dev>
List-Owner: <mailto:drbd-dev+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.15.2


On Mon, 07 Dec 2026 00:39:20 +0100, Christoph Böhmwalder wrote:
> As discussed in [0], this is the DRBD 9 rework series, for
> for-7.x/drbd and linux-next, and later the block tree.
> 
> The in-tree driver is DRBD 8.4. Development has continued out of tree
> as DRBD 9 [1] for more than ten years, and the two have diverged a long
> way. This series brings the in-tree driver up to DRBD 9: multi-peer
> replication, a transport abstraction with a TCP transport, the new
> state machine and meta-data format, and an optional DRBD 8.4
> compatibility layer. The patches are grouped by topic. Some of them are
> large, because they replace most of a file.
> 
> [...]

Applied, thanks!

[01/21] drbd: mark as BROKEN during DRBD 9 rework
        commit: 5b6194036b4e9459eeecfe21137ff251ce3c7bbf
[02/21] drbd: extend wire protocol definitions for DRBD 9
        commit: 4b86158126635d9e3725329ddc46d57ccd0c9c77
[03/21] drbd: introduce DRBD 9 on-disk metadata format
        commit: 8f0ae37b13b07f5767236dd2182bcc98396bc1db
[04/21] drbd: add transport layer abstraction
        commit: 0139097a98379a060163d3a27ff3f850cc7b41ac
[05/21] drbd: add TCP transport implementation
        commit: bac1fe2627f9ecd33556ff0622594029361fe7f6
[06/21] net/handshake: allow the DRBD TCP transport to enable NET_HANDSHAKE
        commit: 34a8aa47247a2283bc3b7a4ae5ece0b9c7fd3ffc
[07/21] drbd: add DAX/PMEM support for metadata access
        commit: e83a94a7252c96ef7e8145462b09b9fe41eb1274
[08/21] drbd: add optional compatibility layer for DRBD 8.4
        commit: 882fe6a23262085a4e65a41762c68684f14d6ef8
[09/21] drbd: add application/resync IO synchronization documentation
        commit: ff40bfa1ebc98661b115b5dd72f22be8c3f66818
[10/21] drbd: rework sender for DRBD 9 multi-peer
        commit: 7ed52b81a2205c5649ef528ed3cb03b42d351182
[11/21] drbd: replace per-device state model with multi-peer data structures
        commit: 3bd4578c151f4d8d2cb03192b5923f5c8d6bc565
[12/21] drbd: rewrite state machine for DRBD 9 multi-peer clusters
        commit: da45a90e19e1569dee9d7ae43b559d0695922bb2
[13/21] drbd: rework activity log and bitmap for multi-peer replication
        commit: c84a736fd1c02c80e83d54e1072162898681d43d
[14/21] drbd: rework request processing for DRBD 9 multi-peer IO
        commit: 222d51c74a1df0e3c767705dca0846b5dda07a10
[15/21] drbd: rework module core for DRBD 9 transport and multi-peer
        commit: 3bc02ff5d2cc7f8d0bc0c6690a6b28a18372fbf1
[16/21] drbd: rework receiver for DRBD 9 transport and multi-peer protocol
        commit: 7fa9349f172b510a16cbb472ab1b85750eef94f4
[17/21] drbd: rework the netlink core for DRBD 9
        commit: 5861e91284b4e28cba572707ceb132fca7cf18be
[18/21] drbd: serve the "drbd" genl family at version 1 for existing userspace
        commit: 5f17ae095c63a3dcb3e5572ea9f7e9f6c3c2e24e
[19/21] drbd: add the "drbd2" genl family
        commit: db6f079164c8ac5179267ef5e864a5be14fb8eb1
[20/21] drbd: update monitoring interfaces for multi-peer topology
        commit: f39093771cec27f9e0bfd9e258a7ac86f586c4ed
[21/21] drbd: remove BROKEN for DRBD
        commit: 0f9f9b83b2f99c9db645485f40ea0a56301a379a

Best regards,
-- 
Jens Axboe



