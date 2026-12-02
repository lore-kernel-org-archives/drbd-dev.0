Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796223662;
	b=eHrszzAPRIVGSxrMqvVCk/9zDFxrF6LKtozGAjDBzfEsRuL8CzX5CKp/OrvRxUMFNSl/
	 oc1RWkSPphqou6NLST41iyQl9IoF6R2gYl2qwgm0nmXbygi6x6P8GHVqyu5oNMJ/J8vl/
	 C2Ahi29DGRdVhqVj8EAgANm4jSLGboIwo7piCKbXettTNAeIBuKP2Y8F8JzHgccz3cUPH
	 j6KFmdLilRdkgbAOQBNnDuDmvTx+qVJO4Nbp5u9ShSuPATGMk/4nNCjkvn8vI6ssKhKgb
	 jR7fJ3x7CtJ3eMv/V2eAfl0Uxe/oGjmUNel3x4Vz3+axvNMbWWiAXZyP8LqjUdGU9ww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223662;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=nupKDcuA9fB+zoaM4OD3dB0ktr5iNhAsh2MT7UfOU4Q=;
	b=ayp508WsTyBzA+sF8nxY7/OSxcUHVQrjCZND47zcaILwTQDC9Myis/GQi9ZVsTv/v+YB
	 nXQYd8xAws+EmD83+WJ2obxBkNsEnAz/1mQeQoLrwSExO2QAquxAU2gTMJdKdtNyMzDu/
	 ni7ZR2RKP/LHqH5h0sFclyoV5Lcywr2EeVxioCzMvP1Yn9VJmM+ko+IIv4+TEFZ4i3GSD
	 sVUQqCw/kSn2ZrWr6a6k2VK1J69BIb8Dqtt2mCVi0phSkqpE1mK76ztpgrw4yU66BiqHi
	 +OwY7Wsk8HsggLGV70MF6IdXnMMlYZLK1nrOxSNzuRtpQUs70fy4aLwOL2442goyT5w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=dX2R6XQf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 375DC606A325
	for <drbd-dev@lists.linux.dev>; Wed,  2 Dec 2026 15:01:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 375DC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=dX2R6XQf
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so8637666a12.3
        for <drbd-dev@lists.linux.dev>; Wed, 02 Dec 2026 07:01:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796223661; cv=none;
        d=google.com; s=arc-20260327;
        b=QEPIMY12gTXdFdWfjNVVzqG9WUAyq5rcO4QYK35uMkX6exmb6E0CgE4vtOX8LsBBMh
         PWV1icFIU0rxLSapM0KuxWHAFtMzc/F4ORY7HRurDUjOxHa6HWtb6GDV/ZSd6W3rmuWs
         1gS1dD2KkGu2X0T3e/hilf4FAAjlBPmh2EXscZLlUYvhVUSVnEnP43JuiIrNKnTVMKyi
         6gOPcEot1noXEwMDXRxb2nZKzpuRjvP0Un4tiZwOODC6uyW2F9R6hyVp1El45Cg8yOnq
         Ti2JNbaKfgqVnU1WKCYMglZM02kco61VSKwjsiA9H8W2R6opDRti/rzp24rbApo4jWFj
         mxRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nupKDcuA9fB+zoaM4OD3dB0ktr5iNhAsh2MT7UfOU4Q=;
        fh=SUbA1CDYoBDCCw+GBrV0tCWI5XK5OQYroan1CFJSd0U=;
        b=W4zWmr500+c5TfhAxX4bQw3MiST2jgLh5cajuONnffOp4fOPV54zKXwglOhlQh9V/u
         yzqaKmzYx+iNHRTVU1SIQa6TyBeNZ2B4KSjHxA3UilqSUPyIDGAd3la/ooaSqjRzPVhg
         ZxhAy2qoWDFKJMqT8UeodLp2OIDmVx22rkrKuEGzvRY9Slj+MwDIKJVYA/1SMyb6UhEz
         pgG1XrkkEv0kj4en0BHD2clL+enJm1yZ1NMUVgGlln0zOSWA/m6ApGy6yEFwNp2FeEWZ
         gNjGydjrYGNflUs0wTyoUiuAhyb4s7+l3BSORucWjH3UPiZSzIBNtFyDp4PS4/hrV82v
         74sA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1796223661; x=1796828461; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nupKDcuA9fB+zoaM4OD3dB0ktr5iNhAsh2MT7UfOU4Q=;
        b=dX2R6XQfYxGghDg5huWYc+uY+F9VtyUKz5D3U6tUwamGhOrP9gG0F4yBRQFl56oQUY
         e4Iuq4Zl5IuY4eYwYkF3ganmuduqzCaN76llBEh7jCGTLOMg2QP9GILSHl3jOZTaSG7q
         ZKdxe082Fu+9+c3OsZygZCkbYP4ca8Xn/p8ABLYJM7Z2BnYKDfxEs0yhhekOzgLloJSr
         eAVCFdr5xQ/vtv1a2zpjzu4tqvDhYOW6KqHr5lnK9qJ0P/6viueQ+fDTczoKjpV+nPSC
         g/QcFqtyL8xnnHRPO30dyWtKgm2EenvHnwEb0uuRAEZyfsCB7pof89qJEaKXrTYcFz9f
         d9fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796223661; x=1796828461;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nupKDcuA9fB+zoaM4OD3dB0ktr5iNhAsh2MT7UfOU4Q=;
        b=Pp/d29AOQVA025UhvyUCo0VB3Z46VVKMEX7wk3lMYeE5bG7TQCnV0gElWZRXRfrfVo
         Nwu++na7ns1ewQSSI4ZadgaL8r9Q6v2Xa0IR6uMR4yXCMZjMRAeT27fSZwg2cNIY9SDT
         aWzbDaWt7uwBRQxyU0cVUJxRbxwCVE3pV0wkYDcexcvdbTrhTVKgwPWJGFnqE4B5yJts
         LJJWZzJ8TSEXvS1JkwLsysN9TDWIpFQ0fxhuBxk0MAEUIqXsgVvpv/m6iEFcPHXsr7x2
         CP+U/r4rNqF8QctBZUHXJuHyBEv2+LCOSG9xVH111SWm3XyhnZxcc6/pNDJr4QqNcYIB
         ZkyA==
X-Gm-Message-State: APuU4Z8PWEHcakDxeptHLbRaC24kyYiImTwZDH3Cq8BRUwVnxo/f+2Dp
	KJgFeZuwOyvrd6mupb4jZCQQ+Nd8lkiQzr4vE6lmqrEJnEhoHBgsXd03l/sCRIreuS5205A9cze
	c3PdEuhByoofyL0p/dbglC7AXcwtMgDACRt5oZaepU/n+/WPZMNrWqa8=
X-Gm-Gg: AZFdTZcqwV8ZKuZIJ7ZI66lc8Syp7prMNSZkEEvJkrevGvzzyhzcRw9MN1A7Ezwou9L
	8W+fnvXO2y9Lb+36N2sXwP6Nq5puu9MB+IsSV9al88K6E/TZTgSZbBK5WC35Hx2Y3ct6zl/hN5E
	TF6PJE0CtI7gQOF0lkJXKcrFOKGzfSh6fmCSQ3D40+pUMCBahiLA69a72OFcXejHEkjS0UzRBaZ
	NpMkF1QvfksAYu1tx8R4j9qmJzIYU9dk9jvepei/M7SJTy4Py2jn50UZnEH3vaj5u+iaefTuIUi
	nuzkExuPSOuE4z4XfuZYdkqMpBfJEmz091Z83RdAi5UMLGWiMSaTjHM8Gq01mB3keFvchJkchRi
	5MqpZc8qVWh9WK/8f7zriJKR0m08KOvL7dScDMzmmOh5gwVAD0fWkRQ1PjqqBiS26IfaCUnkYHq
	9XOJPOV2+xm4Z3esToUz33aHkiM/UXpT1e6WULlctw
X-Received: by 2002:a05:6402:3222:b0:6b8:7e86:3e90 with SMTP id
 4fb4d7f45d1cf-6ba654bcff6mr29073679a12.38.1796223660220; Wed, 02 Dec 2026
 07:01:00 -0800 (PST)
X-Mailing-List: drbd-dev@lists.linux.dev
List-Id: <drbd-dev.lists.linux.dev>
List-Post: <mailto:drbd-dev@lists.linux.dev>
List-Help: <mailto:drbd-dev+help@lists.linux.dev>
List-Subscribe: <mailto:drbd-dev+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:drbd-dev+unsubscribe@lists.linux.dev>
List-Owner: <mailto:drbd-dev+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261126103713.45457-1-ryugitae777@gmail.com> <20261127074019.53346-1-ryugitae777@gmail.com>
In-Reply-To: <20261127074019.53346-1-ryugitae777@gmail.com>
From: Philipp Reisner <philipp.reisner@linbit.com>
Date: Wed, 2 Dec 2026 16:00:48 +0100
X-Gm-Features: Aa3M54rMmqSHo-ha2RtJG8cZz2CTH7rU59DfylpNGEB4CxP693I1PShTgTu0vwo
Message-ID: <CADGDV=Uj8uuBZkPmTMD4LXaeqBExENNjLShUmOC5DssMS6Wz4g@mail.gmail.com>
Subject: Re: [PATCH] drbd: fix resync stall when P_RS_CANCEL_AHEAD overtakes
 the state change
To: ryugitae777@gmail.com
Cc: drbd-dev@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Kitae,

Sorry for the silence. I applied your patch on the day you sent it and
then forgot to tell you.

It is commit 27ce074c32b6 on drbd-9.2 and got merged into master from
there. Both drbd-9.2.21 and drbd-9.3.5 contain it, so your 9.3.4 test
setups get the fix with an update to 9.3.5.

I made one small change while applying it. With the timer re-armed
every 100ms, the "peer pulled ahead during resync" message in
make_resync_request() would repeat for as long as the flag is set. I
moved it to got_NegRSDReply(), where it is logged once, at the point
where SYNC_TARGET_TO_BEHIND gets set while we are SyncTarget.

I have seen your two new patches from Monday; I will look at them next.

Best regards,
Philipp


On Fri, Nov 27, 2026 at 8:40=E2=80=AFAM Kitae Yoo <ryugitae777@gmail.com> w=
rote:
>
> Hi,
>
> More test data for this patch, on a setup the original notes did not
> cover (more than two nodes, newer kernel):
>
>   DRBD 9.3.4 (Ubuntu PPA 9.3.4-1ppa1~resolute1), kernel 7.0.0-43-generic,
>   3 diskful nodes on one 1GbE LAN, replication over a WireGuard tunnel,
>   protocol A, on-congestion pull-ahead, congestion-fill 8M,
>   sndbuf-size 10M, 20G volume, resources managed by LINSTOR 1.35.2.
>
>   Workload on the primary, after the initial sync had finished:
>   12 bursts of 20s 64k random writes (fio, iodepth 16, direct I/O)
>   with 5s pauses in between.
>
> Unpatched, 4 runs: a resync stalled in every run. Each stalled target
> sat at done:0.00 with about 4GB out of sync and "postponing
> start_resync" repeating; in the first run both secondaries stalled at
> the same time and stayed that way for more than 15 minutes until I
> reconnected. In the run I inspected in detail, the target's log shows
> the case 1 order from the patch notes. A disconnect/connect recovered
> every time.
>
> Patched module on all three nodes, 3 runs of the same workload:
> 0 stalls. Every "peer pulled ahead during resync" on a target was
> followed by "peer back from ahead, resuming resync requests", and the
> resync finished about 90s after the last burst. Online verify between
> all three pairs found no differences after each run (patched and
> unpatched).
>
> The stale "postponing start_resync" messages from the side note still
> show up with the patch, about 2000 lines per run on each target.
>
> Thanks,
> Kitae
>
