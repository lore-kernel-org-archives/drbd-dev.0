Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797806254;
	b=jhTt8Rwc2Jiwh/snJI4lTrBAeK7AxEYxBAQfL2G1SFu29yyn9o8h2OIf54v10PGactWE
	 onz8NRCNdTf1JP5Tm6Co8bc0g8PnvVtQyiApgy6FizOZjxbIDgx09RScKtr1n7cmLy6MM
	 znSTUAhz9z31JSTQEfngeZWoxwofZCIhdCLXPojQrRiCeLUbmbuAaGkdghIp+3WPHvQ+r
	 UAZ3ypjInM2utaGpfmAVFiWtQQw/n7u1v0ayLsigj6Ztcl/vNkUw520LnR+pyGtjUZez5
	 +vY0xMoEfBvtgnFdxCWBIt8bUvn1/88P8tonADE/iFPp87XhUIGYrChJvhuV9hm9P5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797806254;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=w8iOACG90uNVeQ0g0iAv655VYHzYsyiHHZg7DSf7+MU=;
	b=amaMmk64Uib7h1WV+jiZXpmsA16Ib/WGFCR9ugTnyPFAHyVpu4uQ1JdWT/MItDO15WdG
	 1dUKOxQHXXHQVK1VIslNZRtqjnR1IX/ZTNFKp7Cw488XyOFQYhhEsFfnvYUqhuMty5cdz
	 hXnAx7E07avN1lz6BAlpbWyJCoXVLv9J6jx3e6XRVEetQ8mVrd/Mc70YndCiZXUhpQiS9
	 tQF8zgJm9J3Ucqug6VKS/aUmv8aK8fQivY+IaJywUM+5Exnvtd69Pp389ftx12NJv35hf
	 zeHLYGEehJND9hy0TixiUClO92hBP2H1GYmH3i37/Xo8PHJf3E0omC1pHI651XVnNdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TDBYZ2mk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6794E606A31A;
	Sun, 20 Dec 2026 22:37:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TDBYZ2mk
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797806254;
	b=VTNFlSjgzB/YKmJIUMmXrzxTu33ArUPk/sVxV89XAcUbIq+wX3h6sD02tO7E510jggbM
	 TMkdZn+qQb/+YCYyELiUj6c7vnESesd3oNro7BYlZ/BOy6l0A01ZLovRw1GQ+JQnkvw2k
	 1kPDHyQiYVmY7mDDo2Zr++TretlutovKQhvHalgu0kftzX72IwSIUVwdlPc5PnVCtBPwM
	 ZYMpY0UwFefbBtUx3m0Wi7Q8ctgUKnleUdkisgLSQim088IYMz1cbti2U5bMrYDVntn+5
	 C37T8M8/4YK1JKAc8IKjdF9Z+HQL4Mry+kyjHndqdOs6Cu53StSQU9C7v38UKOTHQvA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797806254;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=w8iOACG90uNVeQ0g0iAv655VYHzYsyiHHZg7DSf7+MU=;
	b=EKZMfCwTuKnr8ir1vG3SPZJzrKs2SMrdsIJuCGapypaHxM4G6h5nU1vFz6G8aIr477kN
	 BiOhsL9wpy09bPQop4NYHb62BNuTcn5DSNjPf98Bw2SFM1ROVdGzsAipm2x0brVT/Y3Ds
	 SEEF9sZSgW2dYSFvs74g5g2Cla5uDszaFoLomO165lDDRSBS99j0FzPVAGNRVzGmRcviQ
	 m9q1jJaB5af05q4eT3TZzCwM7CGRF5zSve5TGr+ZAIzK9TDlhpXH7JkAD2GU7m15iySKA
	 YROFCS1WYVruroUlzVafyxLA8dh2PvxpD1/a4ntv0EaZikDnsYQonbkfe09bzROG1lA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 866921F000D9;
	Sun, 20 Dec 2026 22:37:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797806254;
	bh=w8iOACG90uNVeQ0g0iAv655VYHzYsyiHHZg7DSf7+MU=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=TDBYZ2mkAw+kWFvG/SroRHgjgasdZ/7h2N7tLzlvRUAy6tOZh8JT/TDdOY5iiq7dP
	 WafhEfXttiNgYHytivndeKgPgXIEEu9GmifurFK8OhSxqJaYgn3RC5TxZDki1Uh2ZO
	 X3VK3tPAmEwIA7dJFNOlpffYqM9Ng5szbLpbfiXF7JpL/V7XA9A+scIVsyTXsg9Uor
	 XTXhpuItZRSAcSmgC7X/UMwW46vYt5jgp6r+emAdvOTs+3V0SVO0ALTmuYE47PEeTB
	 7jsIrQBkIumy7UQLfJI1lhwRWtl8ZFreAh25eic0KUbJCHr4/b6edPz7lY86/qdLz6
	 oU+GWXv2I71RQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 08BAB55DF8;
	Sun, 20 Dec 2026 22:37:33 +0000 (UTC)
From: Zijie Zhao via B4 Relay <devnull+zzjas98.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 16:37:31 -0600
Subject: [PATCH] drbd: Free unused csums/verify tfm in drbd_adm_net_opts()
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
Message-Id: <20261220-kbug-l3346-v1-1-fc81d0684e8c@gmail.com>
X-B4-Tracking: v=1; b=H4sIAKpYKGsC/yXMTQ5AMBBA4avIrDVh/MZVxKJlyiBIqyIRd1csv
 8V7F1gyTBaq4AJDB1teF484DKAd5NKT4M4bMMI8RozEpFwv5iRJc1FKqbKs1FoXCD7YDGk+v1n
 d/LZOjdTu7wHu+wH0L586bgAAAA==
X-Change-ID: 20261220-kbug-l3346-8aab558fff72
To: Philipp Reisner <philipp.reisner@linbit.com>, 
 Lars Ellenberg <lars.ellenberg@linbit.com>, 
 =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>, 
 Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zijie Zhao <zzjas98@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797806252; l=1608;
 i=zzjas98@gmail.com; s=20261209; h=from:subject:message-id;
 bh=+BsGMQ9JtPKPK2UD/4w9mIR0I4muog7tUL/vvTi7e9M=;
 b=LYCns5soaTKkkblNaPVukwlUMFQJy46/0nDJMomgEE43vieXahJ+m1yRhBetQIT38IhVzlv3Q
 2XrcFG2JaI2DKRt6cGB3KFHX1oNcQlMXyG9Rb+ZhCzhKJoNSqSXeQQy
X-Developer-Key: i=zzjas98@gmail.com; a=ed25519;
 pk=HjBxYGLAafapgD/ZkFAPuZPQft4Em3KsG+24pbfhdm4=
X-Endpoint-Received: by B4 Relay for zzjas98@gmail.com/20261209 with
 auth_id=1816
X-Original-From: Zijie Zhao <zzjas98@gmail.com>
Reply-To: zzjas98@gmail.com
Content-Transfer-Encoding: 7bit

From: Zijie Zhao <zzjas98@gmail.com>

A net-options update can allocate a new csums or verify transform that
it then does not install because a resync or online verify is running.
The success path does not free that transform, so it is leaked. Free it.

Found by a static analysis tool.

Fixes: 0fd0ea064c30 ("drbd: Consider all crypto options in connect and in net-options")
Fixes: 4e54202c982a ("drbd: rework the netlink core for DRBD 9")
Signed-off-by: Zijie Zhao <zzjas98@gmail.com>
---
The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/block/drbd/drbd_nl.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/block/drbd/drbd_nl.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/block/drbd/drbd_nl.c b/drivers/block/drbd/drbd_nl.c
index a1db06d6e0b9..97f9d013fa0f 100644
--- a/drivers/block/drbd/drbd_nl.c
+++ b/drivers/block/drbd/drbd_nl.c
@@ -4632,6 +4632,9 @@ int drbd_adm_net_opts(struct drbd_adm_ctx *adm_ctx)
 		connection->verify_tfm = crypto.verify_tfm;
 		crypto.verify_tfm = NULL;
 	}
+	/* Not installed while a resync or online verify is running */
+	crypto_free_shash(crypto.csums_tfm);
+	crypto_free_shash(crypto.verify_tfm);
 
 	crypto_free_shash(connection->integrity_tfm);
 	connection->integrity_tfm = crypto.integrity_tfm;

---
base-commit: 28528f9c58dca69b99afa308e9e0f5b64693d7a2
change-id: 20261220-kbug-l3346-8aab558fff72

Best regards,
--  
Zijie Zhao <zzjas98@gmail.com>


