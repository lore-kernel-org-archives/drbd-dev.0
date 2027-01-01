Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798841955;
	b=pOqgwxdOoHp6GwRuKbWR58j3o33+oKY7jAAe0za87/W8czm7bR/KMVeLpLcaZtw0HohY
	 MFr4hsc4mfyM3Y2RmKLIVhNToK3/QYtPIvBYckyToM4uljgPzO4IQDN9jT21qtiTas3YF
	 it9NxNLKTvIT+wuQjEbEwMcP+Z6pnit5BqBdwxKleXT63g8g0XlnaS6PiXEkhD9z49pc7
	 +cbba6NxolmBzKe/jC7DyTVAPt5uKM1YTIGJRcSQghdz3MbQavn5EW/4G+RWxLX+OOnMs
	 IVRox4o9z3zqBBekMV1hEhpnct5ZICv9ezIEL2JUaLaTT5M/rj1dSq4Q48hN2tsLlcQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798841955;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WMsXfKd8uWrh21HPZIm8gFDnqKI0FWlU5yEdjwwbxQw=;
	b=ndl+Hk7gOWmIA7srzQCgQoiqi621OpcVva6zhORVtBS9e8BGaP9zF5PYRzvVGcVkSBBn
	 g7ksAkZKCA5STGlXrkYnLDx1VyGxShDBhjyOhPFDbqjXK71bj847otA2s/IzQWgr/2Yjh
	 I+rnGF+TOQ5zq7mclT2jHtdnKqCdqalZWMqqWUNHZj/3HdZ/e2qkXhqFbfaLUPUlmG3Y3
	 vd8Bp2n63mPoiABUzxqld6W+Rkk+bBW6aPAjJFWmarcDDWWR/NHReVkC7NJEp9aEvpI05
	 KweB5BZULKDg4O+zl9psuEv8c/6OD0mXeqOKpg41XG4hk9CZPxTDoJyQS94bMIDUY0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L8USdYME;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51D08606A68C;
	Fri,  1 Jan 2027 22:19:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L8USdYME
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798841955;
	b=nhKEnEBss0F3hxVjJ4HZkoiuSw8Ndo1tXitpdFi/QUP+02jXqkPL4aFIBYtm09bZsDQX
	 KUoeuIGz/y14x10UQR3WSREMmsdqIPqiBdIEjRo4LSshXy1vwNoZOToKz+fXZaBvCl8jA
	 dfdg4GMvSN01dvkWGAJBTcFrM18ahaGQK5lt48xpAOYP8soJZ4AZd8aQQy+IkGPvmQ76C
	 vj4KA33JOcC7QYEDr0i+2DkIEUfHgaV4WvRbcus2mV9H9+Br/LMc3JzBwHPM5xofS5kaE
	 T4FujJiy78KE6+EwHlo4vkah59pY2t7gmThTxdKb5hby/fk4yYePmWXzAPp1HP1gJLw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798841955;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WMsXfKd8uWrh21HPZIm8gFDnqKI0FWlU5yEdjwwbxQw=;
	b=V98uP61sLolMiWhIk+S6RWrwd8v/N0q+9Iaak5+Gy1ObzNa0hWlwWPaFOKydAVTdpoCF
	 qXPJavwlky/UcBvHGZBtMUtT2HEuXrgxWs2ayZV65icBohCvxnmtnXzSJuieAuTx28WjS
	 nlhis4nk6XOWz/F7RRKg8kWi+xzoqZH/nqDqLYyRTVoEHmCQ9OTha2YuSBer9l61cIECm
	 6jU6BdNsjRTTSdbci2SZoS3Xp/cjMbRNjZYZCZzVkocxzoQotLfjdL5pApEAljbyH4JB/
	 yaY8J1QUVyqqeXdeBtGVcQWNEq774Bnx0Qf5tHyL6TBYHxon5uK3TUL0EOn4X08pvHQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B4E951F000D0;
	Fri,  1 Jan 2027 22:19:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798841955;
	bh=WMsXfKd8uWrh21HPZIm8gFDnqKI0FWlU5yEdjwwbxQw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=L8USdYMEfC4TN7JoYvrwJy1vK2jRXIfe3NDIpdmqYrqvTM1THo9KrO5oGOZT1M74Z
	 OkOHOeYmh3zdtFdzQCKmDwlwQ+okQ4BEPULzomtI96n0C9h4fxnD187ZgJziNncfS7
	 jWf8X4uXnCtYBBK1ZG2PzmeuDX1LmpsDuxyeOskgyW2fezOf3kVgEyd5U8EBrAaBDr
	 Km5yRE6zI62cAfq6H1srnayUgfsh0ULkoR2xJsz2ypMxQae9bD9zbn2bKxbrdD1Bga
	 HXl7RzW56umOgPZTzfphp2bTaGjPePHoOcD3t6Qw6JzuTvWmTYoWaXplYB6VC6NIAh
	 TPI0vlhrvRMYw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 465FE5935C;
	Fri,  1 Jan 2027 22:19:14 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Fri, 01 Jan 2027 22:19:11 +0000
Subject: [PATCH 2/2] drbd: reject an online verify request when no
 verify-alg is set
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
Message-Id: <20270101-drbd-peer-checks-v1-2-b3f9fec9a6f7@jamessawyer.co.uk>
References: <20270101-drbd-peer-checks-v1-0-b3f9fec9a6f7@jamessawyer.co.uk>
In-Reply-To: <20270101-drbd-peer-checks-v1-0-b3f9fec9a6f7@jamessawyer.co.uk>
To: Philipp Reisner <philipp.reisner@linbit.com>, 
 Lars Ellenberg <lars.ellenberg@linbit.com>, 
 =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>, 
 Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798841952; l=1487;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=8V3PARLOCclF6TQ3ggKL5jCgffv2yJF7ZkU5PXYCAfU=;
 b=vLxxqy2qz/6ZE9K+hFNPSyravZ1xLgRbVquAooSnA7ZYM9FFIP/9/+6TD1vXUEM2NGA5MkfB+
 NoP02UqLiEVC/encpyHqO6FpfaEsE9Jqtql7nkGojCX7bg2Hda7YoHQ
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk
Content-Transfer-Encoding: 7bit

From: James Sawyer <james@jamessawyer.co.uk>

P_OV_REQUEST makes the worker compute a digest with the verify-alg of
the connection. It is optional and not set by default. In that case
w_e_end_ov_req() passes a NULL tfm to crypto_shash_digestsize() and the
worker dies. The resource then cannot connect or disconnect until the
next reboot.

Check for the algorithm in receive_DataRequest() and drop the
connection if there is none.

Tested on arm64 with KASAN and on x86_64 with v7.0: the request now only
drops the connection. On arm64, a verify request still gets its reply
when verify-alg is set.

Fixes: b411b3637fa7 ("The DRBD driver")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
---
 drivers/block/drbd/drbd_receiver.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/block/drbd/drbd_receiver.c b/drivers/block/drbd/drbd_receiver.c
index 57ff22a3f1b79..48636c277f721 100644
--- a/drivers/block/drbd/drbd_receiver.c
+++ b/drivers/block/drbd/drbd_receiver.c
@@ -2757,6 +2757,11 @@ static int receive_DataRequest(struct drbd_connection *connection, struct packet
 		break;
 
 	case P_OV_REQUEST:
+		if (!connection->verify_tfm) {
+			drbd_err(device, "peer requested online verify, but no verify-alg is configured\n");
+			goto out_free_e;
+		}
+
 		if (device->ov_start_sector == ~(sector_t)0 &&
 		    peer_device->connection->agreed_pro_version >= 90) {
 			unsigned long now = jiffies;

-- 
2.98.0


