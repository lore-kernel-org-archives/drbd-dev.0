Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798841955;
	b=Ck0z18m8dyy5IkeoS8mo6bsvqRQkHxGnoG//Rk+aI74TBdctdMsUvais2gcaxGPWQ+8x
	 euQxKupVUARUlw/T4jwp7IhzyORm58ZwgGPEWPyc936bO//WhcTf5hTWXPEOZWEtypwtm
	 OyLiA9CAfaaJd4UMeXFHCfio3CfOyz8OwPKD7690EjDxgQ+gdgHTD6Y0Gy3ASiX/CFKXa
	 uQ/E0JqeqC/vHP6uJP1+FgLkcFoJbj55aFLWmSuU2FVR4vzMzI93VBJYtZ/mp+78EFa1i
	 G2uKlopfI4SKLO29anGR9qAXT9LXkYz44tmT7RbU76ynPMm8MsQ4x/lBcUJpAmRHS/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798841955;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=g65LDAdhRikBtpV5z7dHlgUzDsoI+tMtUaDLorl/Lak=;
	b=Jq11NYIgruNO9IgC1PJlI7msIzrUQxF316ohpUB1EMOSNw6M4xe7VSjb+o5QvyZTP7/R
	 6w0q5QxghFALDg0k55spHYh108gJZalOyHb7g1ZhPk1O8i2NS7UZHDyFwyOme22J00J3V
	 3HYpQtvWBtBNFSCBqbmg4WbMViAZ/Qy7RloHKHAGkgGV3/9nszIky9v7D6yYGau7VsGrq
	 XLO9zMeNwto5YGfu5OMZmCyk+vS0BnfiL7ogggQj+i/3rTleYgWrywU284J56QN7ts50X
	 ZWhwDJMBHvVxef8NayM42Xtsfank3HU1CR7qAujTUXdFbtH8P98t+L4zocGq7NSN7dA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jAcO9RnK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A884606A68B;
	Fri,  1 Jan 2027 22:19:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jAcO9RnK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798841955;
	b=e3k57IIEOxLsv5uTt6GHt/y/0KSB798+BrRb4TPRvaiWlPWydFaxEhIU80+wNj2vSig7
	 gho3g8gCjMnOMPYRrccvHm6R96tU/1uE9H8mxiQrst38jjrNxGp+7OUsI4nUe38EaznqI
	 hSwMHe7xeqJd/AxTNA5Z+XGMNK6Df5JzNVcEvrzj0C9fzKBaSiElXNTIYHxIDBt4OJbLF
	 y1FHP16q+RwD/Ycyyjj+cFy1zQsZnZetsAkMVVeYJpVqQToKyh/y8m2w0VzZhjGuZWHkY
	 M0o6OUAMdz/dQzlmhxjO/itjo3djyrZUlv7bCe9kwScbJTqW6Cv/biGu6BFj6gotdvA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798841955;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=g65LDAdhRikBtpV5z7dHlgUzDsoI+tMtUaDLorl/Lak=;
	b=vza52Pmq79uNuqiEuIiOqq1UovOAFczNwWqHwTxTDMNKZHjPEufmBYOWqeqhgy60p3at
	 iWfaIMOWWaoqBtcvV2K8hqwCvlyJvHlBt1R3UkMkRdEJ3I+KzZMPdrmQ+CrD5/9XN7J0X
	 P3wTIVzYS8E96BcAQiUnNcUNTG0N0bb0GYF9MYvU210ez2oG9JMnj210Rt6wClmHA4Tfm
	 kP997nzJliFsXLWoNwzCi0xk5kdZSGv94Svgt1h6iDOSgAFi6s+V72A78LcJnA1dljqVw
	 PZUcAwoOgHKyp5mS9Nv/BMIB9jCG8X/0tsidpz3+lXSJBOfkJKj3j4G3eV/Uxt1q8rA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 703951F000CA;
	Fri,  1 Jan 2027 22:19:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798841955;
	bh=g65LDAdhRikBtpV5z7dHlgUzDsoI+tMtUaDLorl/Lak=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jAcO9RnKv3Vy8GwIPbgT+sdZoi+jw/mZ9vydTjhuH/ZwM9hmDo0GMHtKSnIg6Ivnx
	 dxZeF38jtWRH1Y+JN/ptZY51FgCcEwnHgQI8lghrLQrDKODW8IVUAKmn3neLSSpkmq
	 YRPfBuA3jtB2R0JMkZ7rsN7VMilnFkzGCkT/4JnLyqL4XLya4jhp9Eje9RDa9cdEHC
	 iJsW8HveGQuu0BVZIyNQoe/DtzJqHGuxlczddORYCl6Mhh5AJnGvRxMjmz9K9cuewE
	 BX8Wx+/kVpaRgIuDsJQFBSHYTDs8CogS3d4LpoB7EuFj09azokauQCAl+C+vtwOBk9
	 6Bkwh3w+3Hpig==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 006525935A;
	Fri,  1 Jan 2027 22:19:14 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Fri, 01 Jan 2027 22:19:10 +0000
Subject: [PATCH 1/2] drbd: reject peer requests beyond the end of the
 device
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
Message-Id: <20270101-drbd-peer-checks-v1-1-b3f9fec9a6f7@jamessawyer.co.uk>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798841952; l=3915;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=dTssznYgkAjZapS+c3lPm/VvyP3SLR2cjybuQYkDzIY=;
 b=VRv5nTw1XSbgVgFzVEfKsQxx3TZIYibqezYtjIjxYmD+55gQf6hjvYFvGru59yJ1TXW1k5jy7
 Qergu61ibqVCNekmle58KCSwRsmeQj1q3B00iDQQ0DtVY3CzNmnnRXy
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk
Content-Transfer-Encoding: 7bit

From: James Sawyer <james@jamessawyer.co.uk>

receive_rs_deallocated() submits the range it gets from the peer without
checking it against the size of the device. receive_DataRequest() and
read_in_block() do check, but the sum "sector + (size >> 9)" wraps for a
sector close to the end of the 64 bit range.

The backing device then fails the request. DRBD takes that for a failing
local disk and, with the default on-io-error policy, detaches it. On a
primary without a connected peer, all further I/O fails.

Add a range check that cannot wrap and use it in all three places. Also
check the size in receive_rs_deallocated(), as the other two do.

Tested on arm64 with KASAN and on x86_64 with v7.0: a request beyond the
end now only drops the connection. On arm64, two nodes still resync to
identical data.

Fixes: b411b3637fa7 ("The DRBD driver")
Fixes: 700ca8c04a0f ("drbd: Implement handling of thinly provisioned storage on resync target nodes")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
---
 drivers/block/drbd/drbd_receiver.c | 23 +++++++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/drivers/block/drbd/drbd_receiver.c b/drivers/block/drbd/drbd_receiver.c
index 4869434dc73a7..57ff22a3f1b79 100644
--- a/drivers/block/drbd/drbd_receiver.c
+++ b/drivers/block/drbd/drbd_receiver.c
@@ -1641,6 +1641,15 @@ static void drbd_csum_ee_size(struct crypto_shash *h,
 	r->i.size = tmp;
 }
 
+/* Written so that a sector close to the end of the u64 range cannot wrap. */
+static bool peer_range_valid(struct drbd_device *device, sector_t sector,
+			     unsigned int size)
+{
+	const sector_t capacity = get_capacity(device->vdisk);
+
+	return sector <= capacity && (size >> 9) <= capacity - sector;
+}
+
 /* used from receive_RSDataReply (recv_resync_read)
  * and from receive_Data.
  * data_size: actual payload ("data in")
@@ -1701,7 +1710,7 @@ read_in_block(struct drbd_peer_device *peer_device, u64 id, sector_t sector,
 
 	/* even though we trust out peer,
 	 * we sometimes have to double check. */
-	if (sector + (ds>>9) > capacity) {
+	if (!peer_range_valid(device, sector, ds)) {
 		drbd_err(device, "request from peer beyond end of local disk: "
 			"capacity: %llus < sector: %llus + size: %u\n",
 			(unsigned long long)capacity,
@@ -2627,7 +2636,6 @@ static int receive_DataRequest(struct drbd_connection *connection, struct packet
 	struct drbd_peer_device *peer_device;
 	struct drbd_device *device;
 	sector_t sector;
-	sector_t capacity;
 	struct drbd_peer_request *peer_req;
 	struct digest_info *di = NULL;
 	int size, verb;
@@ -2637,7 +2645,6 @@ static int receive_DataRequest(struct drbd_connection *connection, struct packet
 	if (!peer_device)
 		return -EIO;
 	device = peer_device->device;
-	capacity = get_capacity(device->vdisk);
 
 	sector = be64_to_cpu(p->sector);
 	size   = be32_to_cpu(p->blksize);
@@ -2647,7 +2654,7 @@ static int receive_DataRequest(struct drbd_connection *connection, struct packet
 				(unsigned long long)sector, size);
 		return -EINVAL;
 	}
-	if (sector + (size>>9) > capacity) {
+	if (!peer_range_valid(device, sector, size)) {
 		drbd_err(device, "%s:%d: sector: %llus, size: %u\n", __FILE__, __LINE__,
 				(unsigned long long)sector, size);
 		return -EINVAL;
@@ -4799,6 +4806,14 @@ static int receive_rs_deallocated(struct drbd_connection *connection, struct pac
 	sector = be64_to_cpu(p->sector);
 	size = be32_to_cpu(p->blksize);
 
+	if (size <= 0 || !IS_ALIGNED(size, 512) ||
+	    size > (DRBD_MAX_BBIO_SECTORS << 9) ||
+	    !peer_range_valid(device, sector, size)) {
+		drbd_err(device, "invalid deallocated range from peer: sector: %llus, size: %u\n",
+			 (unsigned long long)sector, size);
+		return -EINVAL;
+	}
+
 	dec_rs_pending(peer_device);
 
 	if (get_ldev(device)) {

-- 
2.98.0


