Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796228039;
	b=pPk5tvSJucInfLIb+CFoljdE15wCd8skg8x1RM00ApzOBIn1wkfSRx/rIRJ7fqzAxOPd
	 dhkqRXEl7XkvXeWfdOpzBLMLpcKgeskFLLrdeJWjn8ntiRXaetuqjm28cdDzeicKxG7ZG
	 tJGrlRO3B7K+MrmNGQEOyRmiCdrHSBgCg27IB28dwO72JCpJ0KT6bZqvxCofOIySeVdFI
	 A8qRiWA3c+6GT3h69hAvF8icWl6zYSt27O4PwMrm3dm2DdijjkuGMfi0a5VHx1yh73f1l
	 iu4qWp8YrxRY7kqo/6uu01q+6itMykmMEI2rREVE0ly1Jd4S75CTqZoOI4QRDsFI2bQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228039;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=c5ywbRK6Zbmv3opFskn4CgXA1wTVqXrkkhR5pGKyQb0=;
	b=LGCeG/pWO56Mm9rlolA3XuPRBHwrCirVMbFjq84/2sSHoHXQ9OSVcDVMOTC0Rg/dvMqF
	 2AxgeI6WgWLS5yotKv/eXdY+6I2ckd9u5U+9vUXxRIJNKyGXfC6FViZh9rZF7M+yOf7cb
	 b0fpfglaYgXs2a05XqZvU6hQKR8CCOmEvPNZAmyegUR20vsL6fiLS50lolTPDeGo7nXcf
	 BgJyZBBGC41OG+5bd2b85gFwdsGMXU/F5nrqPToDWWq2YeT2Bzxv/FuuEtEDBVQr+lu2R
	 58hPSpmQSSIEcuSSYhdJjHU9nUcKQTUz4sYcYCAiJPGVHw1s4msxwmsKkf8/fiG7fjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=ugcIZcI4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B294A606A322
	for <drbd-dev@lists.linux.dev>; Wed,  2 Dec 2026 16:13:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B294A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=ugcIZcI4
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c4322d310e7so1274822866b.0
        for <drbd-dev@lists.linux.dev>; Wed, 02 Dec 2026 08:13:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796228037; cv=none;
        d=google.com; s=arc-20260327;
        b=X4e/A+wgaJ4SaajZWeWXHXC3Gnc7xeuvVIu3cupAVx6orhH8gCOqYFfI23I5b+Jvoh
         oZobgBZneqdBQheAXcTzFeyP0UsrOfqhXz8zrFSqWxsri9hiWnqN7nx2TLKZqJYyBo67
         rNmHtgkUWft+cAlE3tIvjPgjxWLm2eTglLjh1xonfnWx8GMOYriTeRZ7FO04u7bOpI8u
         uxC3iEKnZOuPVU+YRl7qOX4yZpUM8TQBRryqgok73J8X545qhBICTehNbuxsT3Omn9C4
         B1bodwTYJmUTaFcR9qUrMZ17P/QhQ6bqKV2HKzLtIhkkkBqNjzUVusybTzKgof68uvzG
         aOfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=c5ywbRK6Zbmv3opFskn4CgXA1wTVqXrkkhR5pGKyQb0=;
        fh=SUbA1CDYoBDCCw+GBrV0tCWI5XK5OQYroan1CFJSd0U=;
        b=sFyvLFM8gSHmDPGuqMeP5MfS8zFSsqETxvhENyFim6uDg1vM/jHhHUJSedqdCGEg3t
         v32BWWKvwMMNPain8jfptb8YFMotAs3ehPpzUEE+4ac9g9zfgmIslLhTXgbYpk+eu/La
         Xqwe9P7I025sPDgqx7JeS2mbUorSQoa+IWQuj5I2zvALRXXqhD4mXlC+VTWCXteYl8SA
         cj0anjOKC78A4+a5gX0NsjimingF39rus8YZQI9ffbCAlGVzvPZxANAt2SDZyQiMEqbX
         a7zbKHI3iivWgaCuoCRk/o/LK/8JcFxV3XpQ16AC2zzo/WvllZnAJRyXcRWWhjpLZC/H
         QAAQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1796228037; x=1796832837; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c5ywbRK6Zbmv3opFskn4CgXA1wTVqXrkkhR5pGKyQb0=;
        b=ugcIZcI4MfnyS3jLLTf9piEVu/VViYtWT/up9vftCOGirr563ai5T7jwInF5dNtUH1
         FGAHetPbWma7slbhMkBtA99LL00NUWfJ8h9ItDbaP4RXUSmaK4m/yEuwu2QRlFsVY7j/
         yt3p7AdSmxHse+qocqZDKao6aN6BflD2/d6jCebspgOBiNXdH40flQQY9Rgd9Lf7kJA9
         qeiPfOl0EUw+YDNudDfbSZY0XSR0QnjsP3sjbGDBs0P+j5T5knA6lMk0YqCI2zGnMx3s
         eEmrE+knu0W4GGCTy7ZJQ+OQ9HAJ31nkDnslasmkmyg0adH6qP3tY8k6L8qmI7/StrP5
         aUug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796228037; x=1796832837;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c5ywbRK6Zbmv3opFskn4CgXA1wTVqXrkkhR5pGKyQb0=;
        b=vjUrCDdz2n5dO8FQ+2d/XH1FZuu9aQ20uR5CNuMvzZwBi6s3R3eejQIHNfSj6+Yoq2
         t0k/C2nn7WD+JuhyhBCt9xjcijVScXf3gR6qIRKijuYkhyBkjaQY6s2eDzGNhWBVzY0W
         Hqz48yARRUb0qr9+KAKe6Wlk6EekFafBH+ggwQzCYloqjCiiC6U33qkUCHvGa34Qjin4
         q1r5fjjIS1B4oZgZvjhABWggA+MrGzAbg97VRU+/VxsjSh/e2O9fEkgQ2MCJ0VENt2La
         qlWvwDdv6CZKl89JXYJlqASaXt7HTODFQVF6/NCSmWg/ljsm79KK4R5wte7D2tFN0NM6
         PHyg==
X-Gm-Message-State: APuU4Z9LnqANTv59/bmao9oKoT/AW2F0XZf2QIw4CoS9Ek1NOL1+kf4Z
	coRCz1TxYDIlJ2NO/YAIoNzTMTUofTjH7egzqGYwlUG5SI7tClPjWsJjQmrlwD1ak683WdLxCOt
	DzXStikSkvvc7OL0vhkp1d4q1jxE1fn6GmQZTYKcV6A==
X-Gm-Gg: AZFdTZdSb4eH4GRpg/e0801SoLcXtm4sE4Uw4Nwgrqg13WUyis/a55Cvf1Lewr5+HiY
	gP3ohQ07IFZG31VCNu4IwoQ+6Jd1B2CRUK8NvoGK9zoCQWzp+RJIqeGIfakIWCUCRshCB/oXH2Y
	rbEaXaMsYkqbMrgRXb8s87JwcrGz5izOMd7nHKzREKuDhsjh1PMy9Vy6RktzG4SUAwV98SjTpHc
	eFRykCsyOPYWtpiFbiJhB7Ns/6yvIu2FDLIUEopXSAYR/57aM6XqaeQ5yVx2mag9aMJBl6oBONv
	Exj72oiSDQvGLXBzWBHk+6bpGCIHBmpEXVg0KkdZm2ZS5ZDdyMW9GL81xyeEK4UBo5hc322fw9I
	yjm7pjnZXGQYUnMTZmV/NE90G6HpmJym3qNsjDJPI2VtUA0rRLKe1ygAFNoJ84X7Y+yP2zPccyK
	g9wS9nBq7hS2BXruddeUI6cEbaIZISPx6vtg6z2A5X
X-Received: by 2002:a17:907:e11a:b0:c3f:98d4:dfe2 with SMTP id
 a640c23a62f3a-c513aac21bemr2168376666b.18.1796228036999; Wed, 02 Dec 2026
 08:13:56 -0800 (PST)
X-Mailing-List: drbd-dev@lists.linux.dev
List-Id: <drbd-dev.lists.linux.dev>
List-Post: <mailto:drbd-dev@lists.linux.dev>
List-Help: <mailto:drbd-dev+help@lists.linux.dev>
List-Subscribe: <mailto:drbd-dev+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:drbd-dev+unsubscribe@lists.linux.dev>
List-Owner: <mailto:drbd-dev+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261130070234.62459-1-ryugitae777@gmail.com>
In-Reply-To: <20261130070234.62459-1-ryugitae777@gmail.com>
From: Philipp Reisner <philipp.reisner@linbit.com>
Date: Wed, 2 Dec 2026 17:13:44 +0100
X-Gm-Features: Aa3M54qLz6r2YijBTsSagO-JOQf_0MN5q5k04jblrhj3fDaOUMVO3dsxHgt4LUs
Message-ID: <CADGDV=XsWg9vJMQ7Jb3y3+KUzdVbBKdo7kgKbD--UDiDqwM-9w@mail.gmail.com>
Subject: Re: [PATCH] drbd: drop a postponed resync start that outlived its resync
To: ryugitae777@gmail.com
Cc: drbd-dev@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Kitae,

Applied, thanks. It is commit f05e633fa940 on drbd-9.2 and will reach
master with the next merge from there. It will be part of 9.2.22 and
9.3.6.

Best regards,
Philipp


On Mon, Nov 30, 2026 at 8:02=E2=80=AFAM Kitae Yoo <ryugitae777@gmail.com> w=
rote:
>
> do_start_resync() postpones itself while a previous resync is still
> active and retries every HZ/10. When the start for a Behind->SyncTarget
> transition is posted a second time while the resync it asked for is
> already running, the second instance finds that very resync active and
> keeps postponing until it ends. It then fires from Established and calls
> drbd_start_resync() for a transition that has already happened.
>
> On a 3-node setup (protocol A, on-congestion pull-ahead, one slow
> link) this showed up as about 2,000 "postponing start_resync ..." lines
> per run on the slow target, followed by a start from Established once
> the real resync had finished.
>
> The callers that post RS_START (resync-after-behind in receive_state(),
> the Ahead->SyncSource timer in drbd_req.c, and the postpone timer
> itself) all do so while the peer device is Behind or Ahead, and retries
> from drbd_start_resync() set B_RS_H_DONE first. So a start that finds
> the peer device in any other state, without B_RS_H_DONE, is stale: log
> it and drop it.
>
> Tested on DRBD 9.3.4 (same hunk applies to master and compiles), kernel
> 7.0.0-43, 3 diskful nodes, LINSTOR, 2 cycles of the workload above on
> each module:
>
>   unpatched: about 2,000 "postponing" lines per run, stale starts
>              fired from Established
>   patched:   0 "postponing" lines, 0 starts from Established,
>              "dropping stale start_resync" 3-4 times while the real
>              resync was running, every resync completed, no
>              out-of-sync bits left on any Established pair
>
> Signed-off-by: Kitae Yoo <ryugitae777@gmail.com>
> ---
>  drbd/drbd_sender.c | 15 +++++++++++++++
>  1 file changed, 15 insertions(+)
>
> diff --git a/drbd/drbd_sender.c b/drbd/drbd_sender.c
> --- a/drbd/drbd_sender.c
> +++ b/drbd/drbd_sender.c
> @@ -3223,6 +3223,21 @@
>
>  static void do_start_resync(struct drbd_peer_device *peer_device)
>  {
> +       enum drbd_repl_state repl_state =3D peer_device->repl_state[NOW];
> +
> +       /* A Behind->SyncTarget or Ahead->SyncSource start can outlive th=
e resync
> +        * it asked for: the postpone condition below is then satisfied b=
y that
> +        * very resync until it ends, and the start fires from Establishe=
d.
> +        * Retries from drbd_start_resync() (B_RS_H_DONE) may start from =
other
> +        * states. */
> +       if (!test_bit(B_RS_H_DONE, peer_device->flags) &&
> +           repl_state !=3D L_BEHIND && repl_state !=3D L_AHEAD) {
> +               drbd_info(peer_device, "dropping stale start_resync (%s, =
%lu bits)\n",
> +                         drbd_repl_str(repl_state), drbd_bm_total_weight=
(peer_device));
> +               clear_bit(AHEAD_TO_SYNC_SOURCE, peer_device->flags);
> +               return;
> +       }
> +
>         /*
>          * Postpone resync in any of these situations:
>          * - There is still activity from a previous resync according to =
rs_pending_cnt.
>
