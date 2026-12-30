Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648892;
	b=LAPE4EhZYOzrZP7yud/TiuIIE7JmuaTTpzWZHo4fggFikn285GadQgjXbvW6s3hecYEM
	 85cu9g4TWmf+QR+qOEeB3i/PPgizQiQ/B6MFotoT79Ob7XKieO6GEkTotBkaYcunKKJOg
	 Ph4WBtLZFCfFTxncc77oD2NJX6eMq3ZkdC7z4n3m/9WCmS7L7rJsMzAYGMpHs0PEBf2fw
	 XOEZ0WtUhB9ZfXgBLW1vIVHvZWz0C0lyjBDvxDVwTlZQxHe0bkg77Ex9OIyJnuLUhz2or
	 YipBQiE/CvhrQ/ko6DTPBHCQgQYNi/HTgFySDTJtYYqnFnOAJK7Rh+ugZHePkYHbS3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648892;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:From:To:Cc:
	 Subject:X-Mailer:References:In-Reply-To;
	bh=SvHGKxjeLKxR+LScbcf6NmaY6bdujucK1WDDIMHYq3Q=;
	b=29zrRLxJsCUf4EagsoJJA42yJc4d10RG3BwBLVD0U7TGmIRM6Ad6iAeomj3XFAak2Tfj
	 YhQryPb0ijxrBzEfdfGjaZ1WRMmg2ibM6kd/1ZUu1cq697CIprJVFgLnSnyExLUCZfAOl
	 3sppBXgxUec3UV29Nd0/Q7LwZRI1c0wP+zSb+mmuOt4NlNkDGF59Nr8LfUvcYxWtty0pW
	 nb8pCy3eFCwT+cWJuDTxe+gkvsJH4Q3qkSR8UxWLxP8NMcRnrAxyqk/vEBHXzOV7Vd27V
	 VeWpN015X9/tG5xwZW5nbBN0xZ+eWsKLRGHD5qFgDyOLcK1ZKf5ua8XnzPr/Qr/gGXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=djAIXp+h;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3768B606A683
	for <drbd-dev@lists.linux.dev>; Wed, 30 Dec 2026 16:41:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3768B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=djAIXp+h
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so57786505e9.1
        for <drbd-dev@lists.linux.dev>; Wed, 30 Dec 2026 08:41:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798648890; x=1799253690; darn=lists.linux.dev;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SvHGKxjeLKxR+LScbcf6NmaY6bdujucK1WDDIMHYq3Q=;
        b=djAIXp+ho2TCI69I4rdL89cr6lF+Fvqv0+11Dojfn9a0Q/9pLrD5pbxBnDwizPhg6p
         tdFxTHW6G3+XO2CNcNPCPPBC2nAvMk2yvZXf6D66lCJPPyr1JYI3C6wPsuw5pmzoA4TH
         OIMfRkrg+RAq4PKMkH2yt/2Eqjbq/4QlwyuXqG/dk3UKnxOolSZfRHR0R/xgKMVFtbDB
         atoah27PV8ezNFLKDYlc2kyIGxYMU4hDJqadfuD9gterEN6PaeL+4+0ZGGJLefJj5bSa
         2pVrR6sXu1t1jZBHwaM/SptmXqwhZT0kslGof5yiSO51+/RQxqXcFNIRbmxHGhzVv2mE
         gB0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798648890; x=1799253690;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SvHGKxjeLKxR+LScbcf6NmaY6bdujucK1WDDIMHYq3Q=;
        b=sNO5REyzdQnt8eNtVhU94BYGvZqLvEyWhR4NTfUwUQSbU1ehwBD+h6TXE7/DFiAX/7
         yjHz9TETuBCK64fhnL3ZgYvhxiOcXtyuKH2D1IhhExkoepktx8AHgMxd5c+il59QroZN
         6HCynhILFwvo253ilSzK66oSiE8vzzLjq4CTsUuQLDQWnWTXZkdIqgDFIUi5Pqu/fVse
         A8+CE7EtG/PgUdRkYN59nfPEoLMzP8vasHEy8wJiJ5c8IIgPb2inRBKNSG3Xa4u1oYjl
         oOyR1/SdhunAwDEmnmhCsv57i4hUxPwHkeKo6yZjxcKLK6gXxUNwfLFzsqdeusOqqdTZ
         +WfQ==
X-Gm-Message-State: AB4q+uGLPM3y3mxn1CykhVANdJ06WW2f5KS71XUv8hDNyAETulFsDsa0
	4qHsxrj6gDv2ssjxzZCLg1su+F2Ofwmzpv2PJKksOrBIjBmQTdGVJMIq2rMFHesGlzY=
X-Gm-Gg: AZFdTZfjqQ9+BJenJQKUlZJkZsJ2CLfSvQj8EqAgeJ+yu5/vuC5FM43vbjllyBsooTs
	9ntLsFJqYa5tdIoXqk0UbJQhMaMmY0afDMEqERqaEhDFSTZXVR+6dI4nZ3XgZKK5ijD+Wd5e8ww
	Fb6Z/sqnQ5h4HUorFaIMr/0lboGaea/ODE0tJAatU8qxQXSKOpZatbVZkDMq+wY/IOdxWQ3rIBE
	nxUGdVHOhcFVjfaZQ2YFEKJ012TZIqt5jslqHjo9mZa+Cl4diKGaExWebJH5fio6/82YSbH3NNo
	LKDwHbWIfHuI+euc4jJnI4N4ugCngUzfWTQGiVA8kJGlnNHG2NXsNqbwHD0oRUpI8c67zoI0Lg4
	Ypai6LzzK41nfMlb3PafgVxqMphzQdw8g/Fc+kTWtp8HHpjNMgBgdWF1UEiPPV99RXQIU0b67aB
	ouwQ6M00y36CPfuEq0gZmV42UxfVItLgBrclAwL0f8/huEPwz43KtlG3204IXN8OXgKODHlj4sA
	EidHHN+0Bcm3UckGGbc3zzvXDYQ1OjpiO3mrHrCQxt3M/pBBswqW1jWxwkps8nEo0m6CkeYhTkP
	z0DZgCOicft+WhdvM7tzuyExaeBsf16Bu6y4hDXGGDroGwBpHuv7Z7gmQ0hYYp6EsBVjM/5PE0o
	8yNdV+NAg4Jesay+efZGGBz/lfb89R+Dkq1zJPQ8P
X-Received: by 2002:a05:600c:1d01:b0:4bd:8156:d080 with SMTP id 5b1f17b1804b1-4bdcf8ba139mr438344045e9.7.1798648890325;
        Wed, 30 Dec 2026 08:41:30 -0800 (PST)
Received: from localhost (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a20esm747807835e9.11.2026.12.30.08.41.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:41:29 -0800 (PST)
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
Date: Wed, 30 Dec 2026 17:41:29 +0100
Message-Id: <DNY7TGMBH0LI.268PFI62GHDOT@linbit.com>
From: =?utf-8?q?Christoph_B=C3=B6hmwalder?=
 <christoph.boehmwalder@linbit.com>
To: "Syh-Xiong" <1850029304@qq.com>, <philipp.reisner@linbit.com>,
 <lars.ellenberg@linbit.com>, <christoph.boehmwalder@linbit.com>,
 <axboe@kernel.dk>
Cc: <drbd-dev@lists.linux.dev>, <linux-block@vger.kernel.org>
Subject: Re: [PATCH] drbd: fix net_conf TOCTOU and use-after-free in
 maybe_pull_ahead()
X-Mailer: aerc 0.22.0
References: <tencent_CE30CAB98F2FBBFE2D38F4F37D9EB80D940A@qq.com>
In-Reply-To: <tencent_CE30CAB98F2FBBFE2D38F4F37D9EB80D940A@qq.com>

On Tue Dec 22, 2026 at 3:57 AM CET, Syh-Xiong wrote:
> maybe_pull_ahead() obtains connection->net_conf via rcu_dereference(),
> reads on_congestion, then drops the RCU read lock before continuing.
> The remaining net_conf fields, cong_fill and cong_extents, are
> dereferenced later, after get_ldev_if_state(), while nc is no longer
> protected by RCU.
>
> Configuration updates (drbd_nl_chg_net_opts_doit(),
> drbd_nl_connect_doit(), receive_protocol(), receive_SyncParam() and
> w_after_conn_state_ch()) replace connection->net_conf with
> rcu_assign_pointer() and free the old object after the RCU grace period
> (kvfree_rcu_mightsleep() or synchronize_rcu() + kfree()).  Once
> maybe_pull_ahead() calls rcu_read_unlock(), that grace period can
> complete and the old net_conf may be reclaimed before it is used again,
> resulting in a slab-use-after-free.  Even without reclamation, the
> congestion decision can mix fields from different net_conf versions.
>
> There is also a check-then-use TOCTOU window: the congestion policy
> checked via on_congestion, the thresholds used for the decision, and
> the resulting state transition are not serialized against net_conf
> replacement.  A concurrent configuration update can disable the
> configured policy (for example, switching on_congestion to OC_BLOCK)
> or change the thresholds after maybe_pull_ahead() has checked them,
> yet the stale snapshot is still used to call start_new_tl_epoch() and
> _drbd_set_state(C_AHEAD/C_DISCONNECTING).
>
> Fix both issues:
>
> - Snapshot on_congestion, cong_fill and cong_extents while still inside
>   the RCU read-side critical section and use only those local copies
>   afterwards.  This prevents any dereference of nc after
>   rcu_read_unlock() and keeps all decision inputs consistent with a
>   single net_conf version.
>
> - Replace connection->net_conf under connection->resource->req_lock at
>   all net_conf update sites.  maybe_pull_ahead() is called with req_lock
>   held and keeps it until _drbd_set_state() has completed, so the
>   configuration cannot change between the check and the action: a
>   concurrent update either happens before this call sees the pointer or
>   waits until the state transition is finished.  This closes the
>   check-then-use window and makes the policy decision and state change
>   atomic with respect to configuration updates.
>
> The new lock order is existing mutexes -> req_lock; no code path takes
> conf_update or data.mutex while holding req_lock.
>
> Fixes: 607f25e56ee0 ("drbd: fix drbd epoch write count for ahead/behind m=
ode")
>
> Signed-off-by: Syh-Xiong <1850029304@qq.com>

Thanks for the patch. I don't think the use-after-free can actually
happen, though: maybe_pull_ahead() is called with req_lock held via
spin_lock_irq(). Since v5.0, a region with interrupts disabled is also
an RCU read-side critical section, and on PREEMPT_RT the spinlock itself
takes rcu_read_lock(). So the grace period cannot complete while nc is
still in use.

The fields also cannot come from different versions, since nc is only
loaded once and these fields are never modified in place. And a
configuration change right after the check is equivalent to the write
having been submitted slightly earlier, so I don't see what taking
req_lock at the update sites gains us.
