Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816016;
	b=1KLmczq4h9JuQbZ8snzuouTgWuT7SxsoHdtTgpEJWbyhJaIFXT0uavKQAF169TExCS1i
	 YLWghgPrQrDCIheBPBwUKdFkuXhq20Jg3PeBVpQuTT6+1FoXeznpUeCVbk/BV9gBNb5Tx
	 O+buCQb2FM783MggbLbrzz5c8oxjLAikmwUb+W2OL4HJ87G7E1g25JEcAOd+/dlnqDgt9
	 5nLytAaxieO4ATZtw1CJn8HFKC+q2ZPyJAnuxCZgYkMl4QRc8cSadMcbliWccQ/Omz82c
	 UJSuNUmsYKfc+5KB9x9gtnirQcHYrXfu4vfYEYdYb//LQrmalQ3RgoVK2kHOMU6DkUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=EqwHRzFQRF803bMoBjgwJaF7cwl/sd6u4BoUVx5Omzs=;
	b=hTDj7MK+a53bYigDQp7iIm6FAknDRekWDnsFSBdTwsd1QH1QR9HuIwEUkPCVibZABx1R
	 HfA+PVBEV59QfwVZZVkSiVdwEEVqirk5NDNmnaNEYwU2NZmbf+VpRZkYTd54ILT0WM5+9
	 hewf2TvGFBw/U7KWDIkij8LZxLY4ul4WVhFSSpWJLKDRCKEQYCptiXmNQBeSFKxAa9JxO
	 dOXlLqEV0hYMCruznb25zPIukg29lOV2f5GddPsckjqlQ9THT9LAq9+MHl/gxr6Qw52H4
	 owl0kbP4/ig2MhtS9WV0G6uascBHsZoB69VepIyvBJdk6VOc/5iX+CtS60tiV/WrcTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b="CrpJ/C0h";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B27E2606A32D
	for <drbd-dev@lists.linux.dev>; Wed,  9 Dec 2026 11:33:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B27E2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=CrpJ/C0h
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so5116945e9.0
        for <drbd-dev@lists.linux.dev>; Wed, 09 Dec 2026 03:33:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1796816014; x=1797420814; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EqwHRzFQRF803bMoBjgwJaF7cwl/sd6u4BoUVx5Omzs=;
        b=CrpJ/C0hBK9MwNHgJwzk8QzuRsFSCj/utfkKt+wrutOIy6PxQm6MEG5VOq/58SiV5b
         Uvzw5virctKwYTol0hNCSeV9wMgqB02QU8f67xYFq7c5RlbpbNaoNR8leJrZBBnkPrEs
         m5xh/LfE8Y+3QS0sK7Zq4ZszbHROIoqIJRofEw2i+akFXInXBnOa5F8Q+VvQA8CVgLCZ
         RlANlYFcUqE0uMZfDDiA3ySN9dH0OxdHbyoeTtvfiBNWaTBOIAPuBhxN0TFD7HDPKoAs
         ye0jzgS4q6xotYUvWbiLQhn60Fox8uIs5ri1n6wMU1IUXyPODPLPaGCsx8d0aCRHSEXp
         6LXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816014; x=1797420814;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EqwHRzFQRF803bMoBjgwJaF7cwl/sd6u4BoUVx5Omzs=;
        b=Oh94iprmQRWArgTETVwG+NMVOELPC7bUTjCuGN6Eghhw+jwg+mahcaYBRV2HMvjk3K
         lrc3M4iwW/POye1mLTrhNxl7kgbSZb6/sQ6ZVFsJulfGC6bAdC64Ytx6iCVH6FOyZPyL
         Gc4o9I6zI4wNk3g135CcYzTdce5igfTskkOYE09Q4WLNYe4bChk+6V+cKVIq+BVQA2AH
         iiunJsXCg5CiJep7VdO2uWBIv7VqazABRhwAf5pcAAJ8+t87kOz0vT3uK8uFLQ1f/sb9
         A0jdJKh0KCEX9np5//zGACh7Q43Z218McKYJoxlo7cQVRzT5p5Xol2jtEiY7SIL14zoo
         zkFA==
X-Gm-Message-State: APuU4Z8R6wYNZ1ZL3siw/wE8TDEiLBq4rMpfY0s78vKMECWMiUDRKPif
	ZUT2KUn3h40iQEY/w4D7H4hdz9cd0h/913GusNFnbr1mEhO4n4NKDWS9dnlysPyLl0JVG4DdtVr
	jCD5F8rY=
X-Gm-Gg: AZFdTZebgdc4GpwzVXtaw8eumHStCdlCHtSxOrlgg8kxcK58vjxbgK/b1hB4Jar/1JU
	ozBq16hGk8VIuBn4U1r5Yz8yW+fnytoNnMLEM4EJM7XuAdVNNsfddcmuizF7AdnMg7v3lMtnmuv
	NjoiP0J4h+Xb5fimd8cBtVBxbU/W6mKytTPUKEwGdfQ2hl51IRneOhvwZwSpxc35tbVEDxl6ocB
	f81AHUvyzmo0B1lV3Y0E0uIWpOiLYpu/lpyea4azJXM3fC+gg19yz26g2aUPmakk5AMIlRHnevT
	MF0FIaudRqty6N1R4s51UUD/KecOLJjMwQM17kpxZy7bBgDUde1VSoBcSGBZMWHP1ba69bP81yF
	JLsqNrNlP5FBwV2gd1jhJ4zc7jhEV4Ep8wF42Gs6jq+19ytrECcuen0m4nl2lwbK/phiODk8HiQ
	6wSf9fmJ2MJVjhjwl5VZtOWgscWn3wWnPYteXD6wcVGdJdiaQDWvJsvWWbCfcaJFtHQzPVauutn
	FyS2tpWUpiE5pOle3IlQmr/Xn37HRprZ1umNExPIDTgwWUyOmZ6qWo0D0vPA1Yyb6X+eIcNrpex
	pYKLDmfXXm4UizOnAMLec8ipPsNDECxFW2bJlBHj36B95znCl7osiQmc8TXAwgQMK8/l3Cyb6A=
	=
X-Received: by 2002:a05:600c:698d:b0:4bc:5e8:80e6 with SMTP id 5b1f17b1804b1-4bc0ed3a0d8mr45875655e9.29.1796816014054;
        Wed, 09 Dec 2026 03:33:34 -0800 (PST)
Received: from linbit.com (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a0584cfsm6083450f8f.54.2026.12.09.03.33.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:33:33 -0800 (PST)
From: =?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Philipp Reisner <philipp.reisner@linbit.com>,
	Lars Ellenberg <lars.ellenberg@linbit.com>,
	=?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Subject: [PATCH 0/4] drbd: fixes for the DRBD 9 series in for-next
Date: Wed,  9 Dec 2026 12:33:27 +0100
Message-ID: <20261209113331.1837009-1-christoph.boehmwalder@linbit.com>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: drbd-dev@lists.linux.dev
List-Id: <drbd-dev.lists.linux.dev>
List-Post: <mailto:drbd-dev@lists.linux.dev>
List-Help: <mailto:drbd-dev+help@lists.linux.dev>
List-Subscribe: <mailto:drbd-dev+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:drbd-dev+unsubscribe@lists.linux.dev>
List-Owner: <mailto:drbd-dev+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Jens,

four fixes on top of the DRBD 9 series in your for-next branch, for
problems found since it was applied.

Christoph Böhmwalder (4):
  drbd: remove the unused page chain helpers
  drbd: allocate the connection's digests after its net_conf is set
  drbd: don't truncate the divisor in the c-fill-target 0 controller
  drbd: pack the trailing union of struct p_twopc_request

 drivers/block/drbd/drbd_nl.c        | 26 +++++++---
 drivers/block/drbd/drbd_protocol.h  |  2 +-
 drivers/block/drbd/drbd_sender.c    |  3 +-
 drivers/block/drbd/drbd_transport.h | 79 -----------------------------
 4 files changed, 21 insertions(+), 89 deletions(-)


base-commit: 0f9f9b83b2f99c9db645485f40ea0a56301a379a
-- 
2.56.0

