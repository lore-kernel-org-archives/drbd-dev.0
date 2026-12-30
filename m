Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655773;
	b=hItGvdscytBE+P0doW/eRxI+7jgFkwkiEqalluyiyYOvIbVhit+9eTRjTjdglHb1vPcR
	 ufKew554j6V/dlSfn9l2NmnnAYyrhdCjSF2/VKdJtihA3+lWgefgmk5vu/O44Ddvc0ulS
	 QP/mUykBjEJwoETlsKIQy4ryLQNFxAAtLESFgGgZlA4srq+KQ/isQNBynWu/vxm9x5X+p
	 tsGe/AP01nlP21u2MtDOlMUQtJHv9jt0JAz+7yADN+BxlCauy1M8ATJxCDqJB+4EQP6Nx
	 Cw7ib0AZe1RBf5B9BC5+HGwwkf9HkDx04nqmSJ9Kwr5wHSIf80ErLhNozhEZZt10fhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=8tYOHMPPWVVXHaEqERXM1JAC4sIKQS+ua+kRKpDjRUw=;
	b=JGIdlZyiZ6OdFhK6buk/v//MLdSiMuNqkddiHRMkT3Jf5MxRSXURpq7S2CVfjS392utG
	 sd+o69nfUUSQwiOgELKZ4WInmbwLOywj7FTcgyohYfX3CaWzIxUZazim27lRLZ4P0Z2nF
	 zE3taGyrJr8XLEPDj0CdMAp8R84x8GhiMf42/Ntk9chT3kDa4qD2wabi8xwnsdwX2oz+p
	 CymUDzLabpTNeix5QpVTGwZkBy3xPASbTZUDqgR/Jqe9r1BUHtuggFrXUM/sZawivto22
	 QVR+zgYANHPN3l/TXplGlkobIgMFpZkC3CFW8DL/gT83y9qt7E0wZqTaAVVe8uVAsYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=mNqDMsvU;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7962A606A31F
	for <drbd-dev@lists.linux.dev>; Wed, 30 Dec 2026 18:36:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7962A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=mNqDMsvU
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1d6231bbce7so3040713c88.0
        for <drbd-dev@lists.linux.dev>; Wed, 30 Dec 2026 10:36:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798655771; x=1799260571; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8tYOHMPPWVVXHaEqERXM1JAC4sIKQS+ua+kRKpDjRUw=;
        b=mNqDMsvUunXjO6byGG7DAtBtgkmm6JKHqmwuyq0gU4GO6pyDGGS/LCeW5a/gJqbSML
         b76pMz7umfEmInHx8zUGXRr9/rIq+kUu/Ar+qOfIIMdCf0zS5xeQnvJTzBv6rCWXPKWl
         YgyiO/zCOLyRl6oBQd16JCo1pxV80tV9HistNDBz8Z2aARXko6cElTkaPU2ycxU2sqTw
         ecer+YGOsp9f8/5/Pdw1gXk9j4td2hr+E83hTecUPMafsZJ86wBR1hpADsWynOvfcmVB
         vEQgADWYVzHCrPCpPTPp4CUmZJH/RiHbl0PbWsSmJ0EUM9LEpQwQ7xKAKUFdbMVlrLMJ
         uJMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798655771; x=1799260571;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8tYOHMPPWVVXHaEqERXM1JAC4sIKQS+ua+kRKpDjRUw=;
        b=Nnul7lFfWpqV1qiakVY8+83zVrIN6YuV3zKn5epbt5Y8Bm8CQuodIFFYjJPRVVREAb
         eRxJ1Q4x37+sQTBjvj8F694hc/AHexq5J2hX7niPixME9GQQOfcPfBVLrAf688PqnvDe
         ILyDccEShhvAFIJ3WWZsqv/xdKuHaeJgmRpcScM4lFpuxQFKRZKspi3X7/2ZbiPjvwkW
         +lA7/hm67YXqzasYC2iz88Vkelg3lDbaNkArhoBnJJUjrcsIipBX12T76dFfOlisHXil
         6iY6L+3YB9P9eo6pLEUnYYzSyhFqpSmGFn2ZCgu1kHLsgezNBtoH/cJ8loFLLKrRr34J
         42eg==
X-Gm-Message-State: AB4q+uHaiWZNBdZH+fJ8/bBeRQEvsyiMatZnqjqH3UtFai0C/GTyUm9N
	fPTKnFrvo08T/LYsThkNlu6yq1dtiTfOCedYFVi6RRI6mTTwoU/GhA6MfkjgiRq64yE=
X-Gm-Gg: AZFdTZfCAiqiHVvkYxe3MnMOy5Na57akhbiRbQvxeah2rDtF/0lzwtucl3LGJo4RwmJ
	3A+bCz4jSA2J5pnSJwy9o1soUfN7twIg10mf52aKaKtfZGKrMyYwJWS1Ms6w/DDDxMc6Dj17YXh
	oDI7cIiMejw4PeMcF+7h7OL2YuXXW0VyuR6CGq5LAFz8GkAdHXRgDHvk3D/UjZF47LQfMsfnJLS
	M9GJ9ifz6dQtQIRLxGjePcljQ+6eR7SA5HDKJcTXcuF/xj+POjPbBL3qUnHPJBsWDo0QekMApGu
	8nFQSDKMl+24oVIMKhateC7ZaVtlp7EI3Yhd+O97egoY7t0ZzDmy869ps/Le42TV9qrIiRpJYOW
	/77d0D35SSzSc93IX7F6PuFKQmnO2B/QaLn38YthWClcxJi9jaH6rI9c0crQucIUVaa4H5BF8Do
	Eora9ftEAtCgeHFebuYy4cosZsem2EzaxmFeuJifBOYXXL1MOZZfneWv0Z8t1FDEPtYfei6gBdB
	MIBB4+lnu5o9Yick720ypO5zPHjefz0d0usMnmoSYUj1H1fgzs0Y01/WG0r3w36aj13gX8wk/Iz
	4zoOS/15aRoGVPAUqEyShWugLBYvkqP+xgbdexXYLiaH88BdiK+iZ47+iTZt9I7724w8rYrumpX
	Dp4UuIhmkAw05SxBoaKNNF5WhSVw4tzARTOAQ7UhAXaHB27+urUCKrmHqQ4AvE36HmW+h0sZO
X-Received: by 2002:a05:693c:41dc:10b0:38c:6400:f717 with SMTP id 5a478bee46e88-38c6400f907mr26133704eec.6.1798655771535;
        Wed, 30 Dec 2026 10:36:11 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d4f4535c9sm30900724eec.5.2026.12.30.10.36.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:36:10 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: philipp.reisner@linbit.com, lars.ellenberg@linbit.com, 
 christoph.boehmwalder@linbit.com, Syh-Xiong <1850029304@qq.com>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org
In-Reply-To: <tencent_CE30CAB98F2FBBFE2D38F4F37D9EB80D940A@qq.com>
References: <tencent_CE30CAB98F2FBBFE2D38F4F37D9EB80D940A@qq.com>
Subject: Re: [PATCH] drbd: fix net_conf TOCTOU and use-after-free in
 maybe_pull_ahead()
Message-Id: <179865577044.86970.14346393229418084473.b4-ty@b4>
Date: Wed, 30 Dec 2026 11:36:10 -0700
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
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2


On Tue, 22 Dec 2026 10:57:06 +0800, Syh-Xiong wrote:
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
> [...]

Applied, thanks!

[1/1] drbd: fix net_conf TOCTOU and use-after-free in maybe_pull_ahead()
      commit: aa718d5391cb382c59f97da82431cc6e5661ad58

Best regards,
-- 
Jens Axboe



