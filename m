Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515600;
	b=NOcm934UX9+2IX11b68eTNU2DLQGcpuVZOVkxftzdOfHcFx/6WhwKpgIFoFpB2JTeCyd
	 6zxBMS7YolxELBN3LlJPrn69ymBfF9H/gjJztK5qtxHuaTr9Dc1p2pJQij0bmCgDOZVNi
	 YnPE89IVAuVDkQxitEDT4ykVDfL9j6GIhRX+q2GSNuic8tw804gfEvy+dvwrGMtk0c/52
	 l4bo9q2Ny/eOhMTtNgzip3Pr+K72M2lUN+lJkALTxKLfVZGUe0edVIW+7H/MdMGClgSp0
	 VBmvvZpE/e35/KYNJucWSVZzIM2/6TrlCAojZO7zQGF2BwHXhtUZPuxQ61Uhg+8WdnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=BFx1VUza057fJLG57sBOUdQFrKFwvSxdq/MW7Djd4c8=;
	b=l/dvSusiX8RwbrUYo5B8UeIMggrxi0ecXYjguEJV54+0e4xw9UuT5iYpuHFukWcj6IQm
	 qRoCO8wkz5IkKxCC8iF7I7ILXavq8EHdJHnt2Z6FDDqhO6NOYifAuSIniHf8lswN4SXGu
	 CLV+FZL1f+dd8qd37KmzAp/99pmlILlcRkzrnDWrwYUTB2iqF98xhN2mNjH1u3xWYzK/Q
	 DMsWY3Zo1Ar+gKOddGOa8XT/LY8sR5yE38L++Nvc4/7f9RilVfIJUQ8CdY6mvZqGq7U35
	 RdlW3euCidAPYnSjN3nAU9DdO6whDcSTLmDvjm1cvX8MUmfzNA/nGFmRecMvJ8mcnIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=jl+28zSL;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24C59606A323
	for <drbd-dev@lists.linux.dev>; Thu, 17 Dec 2026 13:53:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24C59606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=jl+28zSL
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ec860521d9so446929f8f.3
        for <drbd-dev@lists.linux.dev>; Thu, 17 Dec 2026 05:53:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1797515598; x=1798120398; darn=lists.linux.dev;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BFx1VUza057fJLG57sBOUdQFrKFwvSxdq/MW7Djd4c8=;
        b=jl+28zSLjfkAiYKG1T8lKghJJFqv1ZiIAKTtBPq0Qt23tL9Ask6EMgGya9cmJYNtZO
         1Qi+H+Efu3wBlrYWdMOGyEwVEhgI9rCxewguvYmXTSSBNQ7Yr5qVJsfuP1f8v+ALzI9X
         x0WTSLi5PgRVXiFryIWtQoIjyjUhhzWOs7slIsAxx3c08EfroekJ0/WSKgDS3eVopohy
         kfzAZgEQ4JT14VSuYDtgGGHTrQFFiS122Nz7hh/vi5wXxP2107Z1EHpj4YIKMc3NCU+4
         j5MW7OYDfF0tEJC9wnsPzO1aEVcJ8Wl6qQSELE2sfJHkAY8n99Dx0HIeG5hA1XWA2cnb
         aGEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515598; x=1798120398;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BFx1VUza057fJLG57sBOUdQFrKFwvSxdq/MW7Djd4c8=;
        b=adtH05ZsKAKnqUTwgEXvLwwUochE8NDvQoSOK3Dq9PV+3kz+eXmiT3xazbz0oV7jB6
         8It3abJnY4DILLwmSQk8mwxY8oD8JVq1MfvPojRkPPRpfcubNLfVzCdYQIL0mOyTqOcq
         DN/chCdtEYX87+PgRo9XxwXyDibh7zqmF7GJFlIX81JIFwsfyXML9RDpjMnp/5WQBPKI
         oXtGv4crW13CYqn40zwRAskLnonRdizO30CpRnTvWqM7d8Ee5pInJW1gVj70kCtcHJWf
         G4d2uKJ/tky763bb5lN2qqCGkDURrz5EBciGE1ET87i8S6WO5PuewJAo1NNX96ILL1L/
         tyyA==
X-Forwarded-Encrypted: i=1; AL+hErHl/OtoNsqaIG3KEElG62vgovV2N8Ow8z1Trbqi6w4LnecmYbUKb7XI+jIoQ5PICeNhKtHSFRNmWg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFaezpQygCMAgl7yqvNfNJFIgT2YqCFXEg2B6lmlxVINOMK5KWz
	AkgTVieTc0hniXkpr1oefAgae7aCNyuFfl85EPHkqwetbh1VtOMUqYtp8noNGX7HkYg=
X-Gm-Gg: AZFdTZc0/q6A8J4TCI/0axIInBkv5FmWhpa5pIhLFapXaWHRe7JFKbVeuKP3Y0ylBT1
	1Mwy7ddHo65o4FlpvgN2PUMn3lNuS4zNohri+A6arx0uC0WFpRt+2cm4Zs7cNTqW3IgtqYEcnrO
	Zp2Y6DUQMauBZMSd+83Nk8mdCf+919TMrMDOyRt0auhmXTD2t7anWRBYUJ+dCNsdhiF58DOsy1L
	6LQCqF2nYUBHfxUsynfDfi3uwVIbLpdRSubxqDI6u7z+qSAamc6neaBSfm+kSCGYrGKJcrnedJe
	QoRN7kzZh7h5hYPVnEjrZWqzgvGjaFPC7MXNpCDy4pQoK2CW4NcwKjtdrnGYaMPnYPJVLesbktO
	mFQmXplxrY86ZjCO/NR8Hg36NkdpgEmknji+UX9Gd9HzJU7aBGa70mib88IaPLb4XOL7sS6oWAd
	U8fCflsM3s4Ei1u1LojOtJRbz34ksgAGph7uHF6YJsaDNlPytiPma2wzGU7y07g+79i20Pkwzsv
	oqbkeA/HuQTXRiibW+vwUjYogfyElOm9u2Q8DhnDzD6EnLEwHa71AclmNXS2yWi7vxh9My3MT/g
	hebIM2GzrhUT6LKQRdxdF2TW67rUDa2EM4sQeTURHoriPc+ryPX94M4Yx8IazVangE/gGNHGXgX
	WtrEClfJNDwLYWsRYI6NoK9D/KZN3w3rfbbB0wXQ=
X-Received: by 2002:a5d:5f46:0:b0:4e9:542b:5f56 with SMTP id ffacd0b85a97d-4ec1f1aa664mr4071655f8f.37.1797515598351;
        Thu, 17 Dec 2026 05:53:18 -0800 (PST)
Received: from localhost (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327cc2sm12439657f8f.37.2026.12.17.05.53.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:53:17 -0800 (PST)
X-Mailing-List: drbd-dev@lists.linux.dev
List-Id: <drbd-dev.lists.linux.dev>
List-Post: <mailto:drbd-dev@lists.linux.dev>
List-Help: <mailto:drbd-dev+help@lists.linux.dev>
List-Subscribe: <mailto:drbd-dev+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:drbd-dev+unsubscribe@lists.linux.dev>
List-Owner: <mailto:drbd-dev+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 17 Dec 2026 14:53:16 +0100
Message-Id: <DNN23LCOJVA6.22XZJIBSJFZIN@linbit.com>
Subject: Re: [PATCH] drbd: do not queue a canceled interval again in
 drbd_release_conflicts()
From: =?utf-8?q?Christoph_B=C3=B6hmwalder?=
 <christoph.boehmwalder@linbit.com>
To: "Mattia Eleuteri" <mattia@hidora.io>, <drbd-dev@lists.linux.dev>
X-Mailer: aerc 0.22.0
References: <20261214090631.17054-1-mattia@hidora.io>
 <20261214090631.17054-2-mattia@hidora.io>
In-Reply-To: <20261214090631.17054-2-mattia@hidora.io>

On Mon Dec 14, 2026 at 10:06 AM CET, Mattia Eleuteri wrote:
> When a sync source disconnects, drbd_cancel_conflicting_resync_requests()
> marks the resync requests that wait for a conflict INTERVAL_CANCELED and
> queues them on the conflict submitter (INTERVAL_SUBMIT_CONFLICT_QUEUED).
>
> The submitter, in drbd_conflict_send_resync_request(), clears
> INTERVAL_SUBMIT_CONFLICT_QUEUED, finds the conflict, and drops
> interval_lock. Only then does it remove the interval from the tree and
> free the request. In that window the interval is still in the tree with
> SUBMITTED, READY_TO_SEND and SUBMIT_CONFLICT_QUEUED all clear, so a
> drbd_release_conflicts() over an overlapping range (a write completing
> there) queues it again. The submitter frees it, then takes the freed
> request off its list and processes it a second time:
>
>   BUG drbd_ee: Poison overwritten
>   Allocated in ... drbd_alloc_peer_req <- w_resync_timer
>   Freed in ... drbd_free_peer_req <- drbd_conflict_send_resync_request
>            <- drbd_do_submit_conflict
>   general protection fault ... 0x6b6b6b6b6b6b6b7b
>   RIP: drbd_conflict_submit_resync_request <- drbd_do_submit_conflict
>
> Without slab debugging this shows up later as a corrupted drbd_ee
> freelist (GPF in kmem_cache_alloc <- drbd_alloc_peer_req <-
> w_resync_timer) or as a BUG in __slab_free from
> drbd_conflict_send_resync_request. backing_ee_cnt is also decremented
> twice. Seen in production on 9.3.2, 9.3.4 and 9.3.5, each time shortly
> after a sync source went "Connected -> Disconnecting" while another
> peer resumed the resync. Reproduced on a test setup by holding resync
> requests in conflict until they are canceled and running
> drbd_release_conflicts() on their range in that window.
>
> The same unlock-then-free pattern for canceled requests exists in
> drbd_conflict_submit_resync_request() and
> drbd_conflict_submit_peer_read().
>
> Whoever cancels an interval also queues it, and once the conflict
> submitter has taken it off the list it owns it. So skip canceled
> intervals in drbd_release_conflicts(): they never need to be queued
> again.
>
> Signed-off-by: Mattia Eleuteri <mattia@hidora.io>

Both of these fixes looks correct. Thanks for the patch, applied in the
out-of-tree module.

Regards,
Christoph
