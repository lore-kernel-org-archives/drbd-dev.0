Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798076595;
	b=puhL78GvnUKKrMEnItal1D3Q4IzUy5iAy9tgJGxadp1hUrmFN1BHEB9mL8IgirJeQXX6
	 NV604hklx+k0eaCwAC8gZ3FoupXsNmCSm6MhH79FWv0WCp5hRJsUdsJvBm9U2TPEoxFNB
	 +B5XgInpQV/IVw77s1nsYDNanOvAswNA0lhby0/9+f2EKx7KNiqX0PaMRI3o3l46U0qpd
	 2yvqs080jXekPJuz4UyKoG1D8TPsN6S9iNN6lHWeoUaMZPL+5iJtmevFYnfOWSRoCZWOw
	 otixfPoW2X8lOwPJiz22VsVyq8z5skUSLsWrpfIAvZGAVz0lHIzyAB2HRjaDdu5kC5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798076595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=y+UnUnkNZU5pqn3chaAm1YesH8dqJ396ubXI3HGJ7WI=;
	b=4HzGrKd/is38/uqlQ8pPD18wJZtjT3RsBM9tue4zEoa49Q/muHC5GnIabueGdakKzx7+
	 st6uwnY8wyVyr2HvMkC5MJ3/e29RX6uyMIgBrc6geBkGfRR0Nvy6fdehKnHfbEatOyb/c
	 TvR6Iled48iumby+tM8MclN5Oj8LIriipUyVoLwyOVH4EZWzu23wzlhhZMW0BFKYyc8p5
	 AOwKShUG1IuZcvWnE/9RKTddvoW5HzqqPQFRCdd7RtggtJ1rXlFVRpaXPGjYg4+Scw8Y7
	 8w8aeID3OKL0L+ntCpKJYsrzpw1s632I9FLSvMYTjfCaYWO8HwkbIKhGLzZC9tZP5XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x1JiUlTi;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2E98606A31A
	for <drbd-dev@lists.linux.dev>; Thu, 24 Dec 2026 01:43:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2E98606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x1JiUlTi
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38a2a394335so3336972eec.1
        for <drbd-dev@lists.linux.dev>; Wed, 23 Dec 2026 17:43:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798076594; x=1798681394; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=y+UnUnkNZU5pqn3chaAm1YesH8dqJ396ubXI3HGJ7WI=;
        b=x1JiUlTiKIF8YiP/qiYFxmFVgTMi17OryPFkJ81iaSqOOXRMtq/Hcd0J1cSnUbru7R
         A1cFaM0awhBCRzLjXviTG0s5XAi98XSBhO3450wxJEo6YFERGOR9OuSFzzuQ9FnL8dkk
         fXtZpSouN+deS/L4xbtjXAxCQwvuL+Sda2/ylf2xrI6R2wvM6rKlPRWUKYgwIqNGAVs2
         WzuMVdyJFFQ7AuCWKpfX/8IdbaxcPsptDbkj1+uQzoqIWezLUbzkP7lzjukLnTuWB/Y3
         GHJ3Vm6QVw9rZwxnqKCebvHq48fn+KqsE8rEUpyTxRqT0ya2OcRXKU4Ks3/Fed69Rjgu
         St0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798076594; x=1798681394;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=y+UnUnkNZU5pqn3chaAm1YesH8dqJ396ubXI3HGJ7WI=;
        b=NFfDZfViac7MQspe03TOBEqGT6f0ke38HV1ZNyNEZpgExAMp1/0d/q4W8jnstKuMWn
         +mGBqOKAQzvQ8Y+ckT3QLuG+lZ4+sfn7wE6uXE5S13IKyNKrkFaa5mHdt+LnMIIV7vro
         6wneYbTTHFiA2v53kx+OH+LHTD7IKjVIOXFDp0c3FuPUORxU4pibON7hWRXXb6BG/P6Y
         vgTP4CV2AeXInbpykweltPw01tayGlVycHQeQjwt6Nllym+g78eZRIQiX9Eu3tZoHTVm
         tm6+AQIrl5Dptl9cHRAAWLomQWcW5JYxIKQRpxMaCqirsMtP0keMgphsgbZ3to/6jM3X
         dxEA==
X-Gm-Message-State: AB4q+uESHb4s25Kl/l85z/eFceUwL+/PrZqWuoWLYyF4tWFJ3YzfmZQz
	5HjnLMCYGwm7Rc/TXqmCNEqRAxxsrIEXZBKF23yN34/QCK36LYi5bIeUjcIBDA==
X-Gm-Gg: AZFdTZdtmKgDKlQAwS3HJJQQSIDFxWe5QCoH5Io6bhzHBCdNXi5d/p4cHq1bwOH9iJC
	MYUNmpawZZQgxuTxT8FqSwEdYb9uA0LuPksipcyMWRRe+fndDntS7c7vWSWiNqmB2ul3zzXp69/
	krIrmA4TCzWbaSLNrpL0fi1a8/uVdkUbCVHXliGt+e+G3JaSnCOtLK+HVkAiRQ9KkspC+b8TFC4
	x7SL/GS/T14EwBaaHgb3OG7Qq+vNVR7P351broO5OCek+vfskADTqZtYbtUu/L73JRkAwFFd7xf
	lIHwMqaEiIjqTewg4si7YNwF5G/cq3xYewzkkxSP4CkSUghDLwdB+wJEogHwubrE/ea7ZzY+DCw
	6Q5PhirHqZSe/hZYIQPJO/67/035VTRnEO4X4kDyTdzI/Q/REMXuzyQ96lnOqZFTl5CDWM0plIw
	sS/NgfSP5cPojx3OUkk0k17F5iE2UD/7ucRwL/z8WdxBQruBf2cN2O5yyvicLeyBtH7nY8lqQ0o
	Tx8Qh5n+mUYmEskevTkiPogwPv/vx59wx3bgGeF3j0Vm7eMf0Se6QRIG2o5tdGLc4l5jKkhPCSg
	7tsjPMFA7OtbrOlUHvsw5/pDMQzwjNMSZau6GR6mU8LJAOFAn/XT+wI+G+0VakKgh8WsX1ZPjQ=
	=
X-Received: by 2002:a05:7300:5403:b0:36f:4981:da16 with SMTP id 5a478bee46e88-38b1fc8a847mr9175611eec.25.1798076593853;
        Wed, 23 Dec 2026 17:43:13 -0800 (PST)
Received: from localhost.localdomain ([121.133.58.58])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm11800060eec.16.2026.12.23.17.43.12
        for <drbd-dev@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 17:43:13 -0800 (PST)
From: Kitae Yoo <kitaeyoo777@gmail.com>
To: drbd-dev@lists.linux.dev
Subject: Re: [BUG] hard lockup after promoting a SyncTarget: unconfirmed-generation hold taken on a completed protocol A write
Date: Thu, 24 Dec 2026 10:43:08 +0900
Message-ID: <20261224014308.18399-1-kitaeyoo777@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261222050313.44678-1-kitaeyoo777@gmail.com>
References: <20261222050313.44678-1-kitaeyoo777@gmail.com>
X-Mailing-List: drbd-dev@lists.linux.dev
List-Id: <drbd-dev.lists.linux.dev>
List-Post: <mailto:drbd-dev@lists.linux.dev>
List-Help: <mailto:drbd-dev+help@lists.linux.dev>
List-Subscribe: <mailto:drbd-dev+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:drbd-dev+unsubscribe@lists.linux.dev>
List-Owner: <mailto:drbd-dev+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi,

I missed that this was already reported and fixed while I was writing
the report:

  6861b1154ab9 ("drbd: hold completion for an unconfirmed generation
  only on a pending write"), merged to master as b8f782266 on 2026-12-22
  https://lore.kernel.org/all/20261214090631.17054-1-mattia@hidora.io/

It is the same path (late write ack for a completed protocol A request
while the generation is UNCONFIRMED). Testing RQ_NET_PENDING under
rq_lock in mod_rq_state() also closes the protocol B case I listed as
still open with my RQ_EXP_* check, so please disregard the change I
proposed.

Two data points from our side that may be useful for that fix:

  - The way we got into UNCONFIRMED is different: a diskful SyncTarget
    that is promoted while a third, configured peer has never been
    connected (pdsk DUnknown, a_lost_peer_is_on_same_cur_uuid() true).
    No connection loss is needed.
  - It triggers without added latency as well: first 4 KiB
    O_DIRECT|O_DSYNC write after the promotion, 3 of 3 runs, one of them
    on unmodified 9.3.4.

We ran our recipe against the fix, on master 05370155e and on 9.3.4 with
6861b1154ab9 applied (the hunk applies with an offset):

  - protocol A, promoted SyncTarget with the third peer never connected:
    10 single 4 KiB writes on each build, each promotion minting a new
    current UUID, no Logic BUG line. Without the fix the first write
    triggers it.
  - 9.3.4 + fix: e2fsck, mount and 60 files of 4 MiB written on the
    promoted SyncTarget during the resync, then online verify with 0
    blocks out of sync and matching sha256 on the other node.
  - 9.3.4 + fix, protocol C in the same setup: 5 writes, each returns
    after the ack round trip (45 ms with 20 ms of added delay), online
    verify 0 blocks out of sync.

The question about UNCONFIRMED on a diskful node whose disk is not
UpToDate (the comment above hold_completion_for_unconfirmed_gen() says
only a diskless primary gets there) still stands.

Thanks,
Kitae Yoo
