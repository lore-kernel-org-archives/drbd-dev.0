Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440017;
	b=R4xr4f6vezoqJf9XdmzGhWs81Eb9Yf6g6LyYtuOqIz1LaihXyF6XQtg3etV417GE1Bbi
	 2cHZ1VJJsg/A7taByrlfTfNrpr+XCM5EA1vWc9xh17xK6ceVxxBZxZUPZFDZzPPWVViZi
	 cqYOtjgGdcV1Eev9pVDhd1XQI4VU+ZVz3O4WBqtTjd+ee2VxgCWog+udw0sYDWJBThlJi
	 Emup3MdiJu1e1v246i5Bgaj7g2KAYlPqXkiExPiI6tLGteYLTisQTVj2iiApjSApvQusS
	 7htP/aURCDbiJm9NK6xEgKGGpczCMos2FnQ+GtniKLz1mqFQgQ6ccyMMrFxSzxEaaeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440017;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=rEezD2+3FGVzdR9tBr4TiE70GA2QlH6l4Nmjv/HT9Eo=;
	b=1Mh75fZfBBoCRlVrDZoZNdeeJtGiZVCh64xj7HBfPDARX/nWtgETy+4nTGZgspi1Gh5X
	 Kg6tM5JsmqACaHvX3GMRviavlCGXFqZr186Yi3am6zKPwxtDByWNQF53WW1dNqWGZtmR/
	 ui2FGtE1WU/s7mvh8xmWYp9cuC8VUGbEPeqC/Z8DjiXvJzwmsXmZCXISJjyNu7uKBgOBb
	 h6vpYs9N1mkPpcbNOC23/FukFXdGI/94G7MtpbcRXzBT4ThNYg4UwRRB8/I0FY6CpnauC
	 +mbxO6hen7n0ML1vjQjJ7LXa6NuX2XyoTLeXZVbuJAWbLHNSyhQS7f9/2pgpyMLelpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jhFdYcJJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81D15606A321;
	Wed, 16 Dec 2026 16:53:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jhFdYcJJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5D1F1F01562;
	Wed, 16 Dec 2026 16:53:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797440017;
	bh=rEezD2+3FGVzdR9tBr4TiE70GA2QlH6l4Nmjv/HT9Eo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=jhFdYcJJpvreCFpxNZugtLpDLXg0fzTlpmCRl46euSrcI7LWnxRhKEWqrMbJCbch1
	 Swn1DV0EX+82zMAGM+VZXGHsyDXznF5xGWgeasq/KizbGJTp1YS4J+Lz7O3iyG78XG
	 UkYkgFIz69+vzFf9A8Tw/ekiXDawNx8WP2+oRkmiIYsdTw3SJFB9vXVJ7PcPn0goIh
	 ag+SBs0cUyGbqMrnbiTK3E3VoFMvrvB7kqT+A7bSxIQCEZYPwvzBtIF86VfsuC3wve
	 AfGDCrMmVWX54HpFVgBiQAf5ndSleXmC607FJ5x7Hdf2jlj15ViAMKj7RaIsOvf1at
	 Ukv7+AAdReyzg==
Date: Wed, 16 Dec 2026 08:53:36 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Christoph =?UTF-8?B?QsO2aG13YWxkZXI=?=
 <christoph.boehmwalder@linbit.com>
Cc: Jens Axboe <axboe@kernel.dk>, drbd-dev@lists.linux.dev,
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, Philipp Reisner
 <philipp.reisner@linbit.com>, Lars Ellenberg <lars.ellenberg@linbit.com>,
 Donald Hunter <donald.hunter@gmail.com>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 netdev@vger.kernel.org
Subject: Re: [PATCH v4 19/21] drbd: add the "drbd2" genl family
Message-ID: <20261216085336.36a1dccd@kernel.org>
In-Reply-To: <20261125153511.3060599-20-christoph.boehmwalder@linbit.com>
References: <20261125153511.3060599-1-christoph.boehmwalder@linbit.com>
	<20261125153511.3060599-20-christoph.boehmwalder@linbit.com>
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
Content-Transfer-Encoding: quoted-printable

On Wed, 25 Nov 2026 16:35:09 +0100 Christoph B=C3=B6hmwalder wrote:
>  Documentation/netlink/specs/drbd2.yaml | 2615 +++++++++++++++++++++++

Acked-by: Jakub Kicinski <kuba@kernel.org>
