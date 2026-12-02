Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796188584;
	b=gsnWd/90ZFXBdaZsWClWBaTOCparJGrGtd2Pba5N1QpCf6/B7Rzc6AEvYP+DAJNPhJcL
	 Gt/Mz8rfiwzx8WHlmonc4YHxz4Zi058QjBGndIXYOSPn1isGajphTta/tzCxFY22b252+
	 6xDgjd7CFaNqXwDt6SIo8X1rCuz8/jN4KER27kuMSuTT+rxeAj+a71SCv2dGvjkHkXcwN
	 qOQ67KOJDOuc+5eCUvOuzw1V7MzZZ5tjQI5L3bx9Q8gteBWD/HqJISVT0xWaWbx+XDluZ
	 qQbzKgT4Og9uN4gOpltUcQuPTXCNzMqcfEns8P5h8Gt+9ljZHQFQav/FNCok3wJqyMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796188584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=RL0zhk8zZAUQrAhhLNsjKfZSmuWM7QYtGplIQ0Kzzp4=;
	b=1KMO448yzVgDvK4EzSrO0Thqh27ld8lfkGRcSjaWmRAJsaNd/4pxJDY5H2s/+EdCs1aw
	 LW/Dj/DnmRK86pO7ZjjlthjzBpjNpw7nrdmNzcP6jabR9vZJi3jGEM/lJLF/FGkRBkgZ6
	 zbWpEkINn3zjInPjvG3tTCo4Y9H6aSBhnbH7BbZYXVhtuC7sDBrGtlWQ/py8wmUkJZf4D
	 J91010wd+bSPrDdUmWxA2IO5rcU1q1MZ8ixRhNEP89mYboKF5fvQUyWMSBYXUCLhcQ/uh
	 zx9QbmnPd4D5Fz5Mb38jnNAwRFN5MfW6K7GxnzJLg+uvlkT097zTqSNriVxeNEbNuYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CKF7ehtA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0894606A31A
	for <drbd-dev@lists.linux.dev>; Wed,  2 Dec 2026 05:16:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0894606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CKF7ehtA
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b894d9a075so13938393a12.2
        for <drbd-dev@lists.linux.dev>; Tue, 01 Dec 2026 21:16:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796188582; cv=none;
        d=google.com; s=arc-20260327;
        b=NbuiiueIfpl6zLFBGGk/kcF97X4RrcitBczE5ynBodFAxnkG+SeeiKUmmPkR30gj8r
         zhI2fyPGXtVidm/o7c9zB2F7OMBnvpINUqlhUbuLN2sA60jLreGZqpzem3iL9xSpVatW
         SCDFI1B98tg6fzG6kdp5KEq3xFo396aD7rmzUPmAOGwqgBkGWHfmEoGNJXi+rZ9qSaSj
         ER6FONMpHl2IMgdDeWRq05eYHYMdyTO+qYNsk5SHFrTR/T4e5bn7w7MLrJA2Zpo36UH4
         5AuxgB+LlJh/vvy0r9va0YL8QwRKp7csqbFiCo/XQqR8TZOk5NFXFKzZtcF4V5HPcDpX
         WXOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RL0zhk8zZAUQrAhhLNsjKfZSmuWM7QYtGplIQ0Kzzp4=;
        fh=YMaVNDE1pSv0CscH2JsXpBY0i5OD295K5zK4U1OlWXo=;
        b=JN3oX7GsTH9KWX/UTXcBzf/3XVnfDg4BwMQbcb+rL0RajPnHgMiXVBnGJTvX6fGQyc
         vbBpewU/GNhFLNBv1N9qt5VfNsCRQPQM8mlIHSRGAOjRo/SGU4I4pKIQR+D5uiRLD1bo
         e6xPkxXNBTKN/u9/JVR8iBcTjQuOuET8Bn2yuWCfN3oT+8sfFJ9x5LN490u83rK723ZE
         FRhIBXOM3ha+q3aBwVRrp411Wo1kAx9mYxjxeXHMm3LeBVXT64YeuZicuyAht1WUvNDf
         N7tWRL4avQHOGb3VMk4z2nBmBLzyaEE5ScEKoqD7QbbgU3Mdcz2mTQ+JW45Rg+SDSk5I
         f+HA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796188582; x=1796793382; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RL0zhk8zZAUQrAhhLNsjKfZSmuWM7QYtGplIQ0Kzzp4=;
        b=CKF7ehtA8NkxkvZ6L2A4fHxwSq9MgHsCqlWMpDO//LCb/9PShnVG+oZBUnqYBke/rk
         mo1gnHolj75WtJ4wH/MaUI9k0eraX9GcjlqjGhKgkLjZDRz3nKTcIw4cjrJVNRUp6So1
         i12r5CmAfs7FUSE3/F8obwnXcnJ3wkIzrGSPr1LgV7jyv6XvkjQDT0Y1HoCy2t5SqKTc
         LYFhW/PJUPkD/KxuYwDAr902Hgr2kw/D+b2rfszoV+dfDJqea3liyqh0LQu5R3QKPKgF
         L6VTO928gYD0jgDqphf96wjn5J2yfO7tEpa4T9gZJigdQ/bKnlFt7PuQNwzDVBBYc+eA
         LCWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796188582; x=1796793382;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RL0zhk8zZAUQrAhhLNsjKfZSmuWM7QYtGplIQ0Kzzp4=;
        b=axKY3I0yPP5RhV8F3CFayjI97keQ40vUGU23d8Na4MFcZoQ9/tiIarvou2opWeOah6
         PFL62iAhXmHEMeDly+F+i5ix1QUpcCwreENg+fftxJbpR04tQJBsiAohF6VuPZjYtO+A
         srkqt74bIbhR1akAGf6lTirnofHCTjEIHP0ib4E2z4hCu8pFtEXdA+jwiRfbi89o5sMF
         ZP3d2cTMfV1sRDGMFAnT9MzSFr0wSdrtldNcEkISoBaJx9MuwyN9qRdMcF87N4fGyhMq
         d66QyOJkZkakProjsq2ERsJHmzitLovE0hupKdEGN2c2+uRV3KbJGK7jK/S+GnMM4bZt
         MH9w==
X-Forwarded-Encrypted: i=1; AL+hErEFfRQuBQ2v60otDZtQG15F9T2JzZo+zgEnLO3Td0b7su2KD+ft/+skg5TIQ3s5NRn73QoVvMv/AQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z8rT6lZcQsm4P5nl3ZA7TUbQeJZTuvG0Dqn4biF2lPpn67z5vWg
	N/xrXe8DtlhIluQF7sJxeHykYX9d+y/rViD4s04HMrASMw9+PUliDd021JQ9QW/JM/JdrKsNBpp
	3Re/csOVXM28CQqrnUV1FPme/3AThgH4=
X-Gm-Gg: AZFdTZdfDvFJMxdT0L9o6ZTA60U+Bfspa2ocQ2BgTBlUzFonCzUTFKkidJb10M86kmo
	K7NGW5KXcgrvI6FnFGNCmot4IWfMJX0uXVjXen9CrNga6MvB6RadYMugWXR2acOYDkaR86Bjem4
	j1yhf40qJZ0TiVsq5SJha0fT9uwhjdls/0DX9wXJ3snMKIWtehJegREvZpW050z1Oe/ovajHynP
	t79QYoNvpWeSvQYhdQcraVYxfJVmtNgGnevM/q24ieyUtlbgjExW2dnKXUE4xCavneAbTdojS7C
	1kxYflvUYcqwUQdbZI2nsuImzWMHdugGYpy9jFEQ4Ynjrz7oPbhEEw2N1+t75SvMgXli9ARON1C
	1CeoN3k5ffkiKscevMnOfGeV89F3RrnI8IUP8Lw==
X-Received: by 2002:a05:6402:1e90:b0:6b7:245a:a509 with SMTP id
 4fb4d7f45d1cf-6ba37ebe297mr24208784a12.40.1796188581851; Tue, 01 Dec 2026
 21:16:21 -0800 (PST)
X-Mailing-List: drbd-dev@lists.linux.dev
List-Id: <drbd-dev.lists.linux.dev>
List-Post: <mailto:drbd-dev@lists.linux.dev>
List-Help: <mailto:drbd-dev+help@lists.linux.dev>
List-Subscribe: <mailto:drbd-dev+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:drbd-dev+unsubscribe@lists.linux.dev>
List-Owner: <mailto:drbd-dev+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CAAiJnjo+how_Znv+YBVEQbSQ79iMZMvNBxziE8hhNFMbk_ZrMA@mail.gmail.com>
 <CAGNP_+WOtgrkSZ10sB-SqWQ2udDy_EkRX8jSgWorX9OHFrtf-A@mail.gmail.com>
In-Reply-To: <CAGNP_+WOtgrkSZ10sB-SqWQ2udDy_EkRX8jSgWorX9OHFrtf-A@mail.gmail.com>
From: Anton Gavriliuk <antosha20xx@gmail.com>
Date: Wed, 2 Dec 2026 07:16:10 +0200
X-Gm-Features: Aa3M54rNwAYxaRUio5OZZrtn0tEhrOLJj1fs84DdB0ATOxmQ4wltW4zhqjW1oQw
Message-ID: <CAAiJnjpSB1TZcrotP02XdLE-5VoqgKPOF-EjjcZUZdqnRYYe5g@mail.gmail.com>
Subject: Re: DRBD 9.3.5: False FullSync ("AL disabled at crash") after promote
 without write I/O followed by hard reset (even with al-updates yes)
To: Joel Colledge <joel.colledge@linbit.com>
Cc: Philipp Reisner <philipp.reisner@linbit.com>, Lars Ellenberg <lars.ellenberg@linbit.com>, 
	=?UTF-8?Q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>, 
	drbd-dev@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> This looks very much like the problem fixed by the very recent commit
> https://github.com/linbit/drbd/commit/a5ada0e685dda4b7ca9d6931c9fd3d834ee=
f2b4d
> ("drbd: write the activity log before a Primary records a crash").
> The fixed will be merged to the DRBD master / 9.3 branch in due course.

OMG..., you are so fast :-)
Thank you!!

I also initiated performance enhance request for initial sync with
Devin - https://forums.linbit.com/t/drbd-9-3-5-rdma2-bandwidth-performance-=
test/1309/5

You might also be interested in this.

Anton


=D0=B2=D1=82, 1 =D0=B4=D0=B5=D0=BA. 2026=E2=80=AF=D0=B3. =D0=B2 15:44, Joel=
 Colledge <joel.colledge@linbit.com>:
>
> Hi Anton,
>
> > Summary:
> > When an established Secondary node disables local AL updates
> > (disabling local AL-updates (optimization)), is promoted to Primary,
> > receives zero write I/O (leaving gen-obligation in ARMED (promoted)
> > state), and undergoes a hard reset (IPMI/iLO reset), the on-disk
> > metadata superblock retains the AL disabled flag. Upon reboot and
> > reattach, DRBD triggers an unnecessary FullSync (AL disabled at crash:
> > all blocks out of sync), despite zero writes occurring while the node
> > was Primary.
> > Explicitly setting al-updates yes; in the disk section does not
> > prevent this: the secondary optimization still disables AL updates on
> > disk, and promoting without write I/O still fails to trigger
> > drbd_md_sync() prior to the crash.
>
> This looks very much like the problem fixed by the very recent commit
> https://github.com/linbit/drbd/commit/a5ada0e685dda4b7ca9d6931c9fd3d834ee=
f2b4d
> ("drbd: write the activity log before a Primary records a crash").
>
> The fixed will be merged to the DRBD master / 9.3 branch in due course.
>
> Joel
