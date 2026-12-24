Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798076609;
	b=hZdZC1lOUIawHYvy4oFJMoZtNu3VlQUK4u89pYthm0eQFTPBYYRI55eyy61egwxanJXO
	 nxO22WJDuOoyeNmBkOwhS22hQcSZgfJzEXdYt22LZsxERsgvrNnMTbsB8qn1xst37BwEW
	 8mUMxlHlQb+Kt5qlTd3iY8yNQGfX2+LOTXjKMiWeKqERPBIvXCY7YezgeYmAL160XSqgl
	 kxBR1hPKG1H2ZMo/L0PmuH7ZUE9vpvhlZSaLsT0lqQMQNShZizoLzFaGk+awVd/3jekzz
	 TbVqBCdWOzYU+Y2jEJhX6DuBDe3VJ38uSE0qXmrYaz/Z2ms70XJCUguN2h+WetxmjQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798076609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XOFTJU0EY18KGMyCqZJJGMKBL34yoZVCm35Y+0zDmTU=;
	b=mpAt7NeJp+/YlPyudCYU8797pXeWFfB0EqrXtnkqxUcxT9hXz7vHLYFvIobOQjcOrio7
	 Y1uZAtrlN+3Oytp8a+PNmv64BnsKO97HkTpH8+fwpJp82sOfHPXVSLrLW80m0fwLPFYoe
	 hIIRrYOl0IeMx8QMPAmIyfhk6zxGpRnAYWVCo/2XvwAjCd+GuRW94DvL6b0yjb0iQUxiJ
	 CrjqrF6ciAjsJ+TBYBL1KOkcisxlBS8Ok1g7bhGLrBEJ27W2TdnIICkatCrvOlfk8Mh5l
	 ejkRyWgeCVTC1qA2C1um+YF5+xhf6xvajimTlw6dcC+7GqiR5zu+nHiv+NP+8p6Zi0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pxg78PFs;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0788606A31A
	for <drbd-dev@lists.linux.dev>; Thu, 24 Dec 2026 01:43:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0788606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pxg78PFs
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38aa699ce1cso4178407eec.1
        for <drbd-dev@lists.linux.dev>; Wed, 23 Dec 2026 17:43:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798076608; x=1798681408; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XOFTJU0EY18KGMyCqZJJGMKBL34yoZVCm35Y+0zDmTU=;
        b=pxg78PFs3yGw8gMQxabZcUX6SeS0oEo1+pngEHJQk0Nq7rQK8+WaIBip27R59MI3O9
         1vAJEJaHsFuO0+aIs/oYpVxmqQiU6RQ3bCDnuGVy1a5UuCKfxgDIq/v42kX3LYqtKt5L
         sM8jthZbTYaKFDCogpLTBDzQV4s1WNsGRXn/n0jv0+PC6ahT+KiADtbJt0MSafD4A/zQ
         LCracCNswePIzj16AN0YciE3zmt4TQqaxsFnpCLSYZmnjV1LykAiiNibKTnkZ5SyNf2B
         tkm+mWeHvaU0Dd4eOg0bchnDyVBCxvMih8INjPp7nMR6pV2WrJWCEyC9TylhHGMof6vN
         19MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798076608; x=1798681408;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=XOFTJU0EY18KGMyCqZJJGMKBL34yoZVCm35Y+0zDmTU=;
        b=poHbuovz4YMNdYMz+gkZbhaiK46GJe7bNwpwACOOeDyWyEzlnowBuNRiYxnMPJ5PNN
         W7EKDnyy3Ka4El9/Jqy7L2qvZX6oV5yR7zG08UVODVEj1H9XxgCr7QiisiLkM+UWeDGC
         zPSwxzshwR3ZhahqK/oHQYUaAV7guitfxg1WUS5PGj7n9MmwvhhuOYOAJADQq1DMHIH4
         cSgrTXf1+d0TcH/0Kwi+a9DjD0euliZGy5ylVOFrgi6F0x7IdHDgtsA12yyhuM/wxMBR
         w9uE8n/N6SCWfE/HPdVdjJwtkhVF5syu2ODyaXi88VDcESVu2aw1d9qcb0Wm59ZAbLjP
         Bwbw==
X-Gm-Message-State: AB4q+uEjES1knZ4l2CyAoI56Z7YBuE6VQZYZ22hCZ/c2jCPDztu9sRVn
	SwGUfR3Xqs4lItwxiUY0HafzoxKsleQTZKPEi0XKXXMSE3ezL2PWBQEP6GC04w==
X-Gm-Gg: AZFdTZcHfZrpjNhKEgJX0QWleKCoIEJoDU6yB956nxdCP57uWAfBnO7G9h3TD38lfKO
	72UPFk5xtkfDMehRiqeti9B6/OddqmIsuEnADx1wy0Ldu+GcrvJnPuoJNfhCJV4IH48yJ2GqVAB
	fw3uAFhILagFn6MG7yEHdZVxeGtzjNpI75/BmSpPj5aJfeN8aQAZfjkcLkdcV8VWDCOh/Bl1Tnq
	Dr99008vAWlats+m4muhOFOeqOjWtum988ROa2FX2aFOY+udtZ9nFTnQdVHc56QvCN8+QQbRuXr
	CNVsPWmwLUL8JV2f2UXTQwhFtE7utgQaNz/ab0nWK92o+rkjLZDCQucZKCaRkA37K9HCGs5t3Sj
	qPBZhN7uTHDJlTMF01VHHJxBGujpsNxiMkw1iIRuCcCqCMyVde8TjHN5DYBQ197Ylq6PjQIXBoB
	bFv6Td0t1D7pP3gfPhTsgBGyMP1OkZzCaXiByaYwZAukSvNtXSi9kbt34TPD1RK0KfXbQzDjxmG
	Q6bS8ckvEYra3lfS7CIAa6M9I4inL0napjNppYHcixRoAzRpiw/1dg9pG+2d54+DHLB/EJJntWx
	jm298YkCvp7h4Iipq25a5gMSYDamZfk9q2NksW5zTDbV6MZqahWyZhtsEIxdGbJxRdnAqTT56g=
	=
X-Received: by 2002:a05:7300:4349:b0:389:9662:df38 with SMTP id 5a478bee46e88-38b27839c6bmr10622232eec.5.1798076607793;
        Wed, 23 Dec 2026 17:43:27 -0800 (PST)
Received: from localhost.localdomain ([121.133.58.58])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm57666079eec.24.2026.12.23.17.43.27
        for <drbd-dev@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 17:43:27 -0800 (PST)
From: Kitae Yoo <kitaeyoo777@gmail.com>
To: drbd-dev@lists.linux.dev
Subject: [PATCH RFC] drbd: do not make a resync request depend on writes the source does not get
Date: Thu, 24 Dec 2026 10:43:18 +0900
Message-ID: <20261224014318.18468-2-kitaeyoo777@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261224014318.18468-1-kitaeyoo777@gmail.com>
References: <20261224014318.18468-1-kitaeyoo777@gmail.com>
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

A Primary that is SyncTarget makes every resync request depend on its own
write stream: find_current_dagtag() returns resource->dagtag_sector, and
the sync source holds the request in dagtag_wait until its
last_dagtag_sector for that Primary has reached the position.

The source only learns that position from a replicated write, or from the
P_DAGTAG that w_send_dagtag() sends when drbd_should_do_remote() turns
true. A source whose disk is Outdated gets neither. If the connection is
lost while writes are in flight and the source outdates itself before it
comes back ("lost-peer": it still sees the Primary through a third node),
the positions differ after the reconnect and nothing will ever close the
gap:

  target, Primary:   resource->dagtag_sector: 8656
  source, Outdated:  last_dagtag_sector: 6368
                     dagtag_wait ... ResyncRead (16 of them)

The resync is announced on both sides and stays at done:0.00. The Primary
has no UpToDate data (own disk Inconsistent, source Outdated) and stays in
suspended:no-data. dagtag_reach() keeps answering DAGTAG_WAITING because
the connection is up.

Fix this by taking the dependency only for a peer we replicate writes to.
A peer that is not sent our writes has nothing to wait for. When
replication to it starts, the state change sends it the dagtag as before.

Reproduced on 05370155e and on 9.3.4 (3 nodes, one of them diskless,
protocol A, on-no-quorum suspend-io, 5 s connection cut between a writing
Primary SyncTarget and its source). With this patch the resync runs to
the end in the same test. A run without the cut (5676 writes on the
Primary SyncTarget during the resync) ends with online verify finding 0
blocks out of sync and all writes reading back on both nodes.

The resync from the Outdated source still ends with both disks Outdated;
this patch does not change that.

Signed-off-by: Kitae Yoo <kitaeyoo777@gmail.com>
---
 drbd/drbd_sender.c | 25 ++++++++++++++++++-------
 1 file changed, 18 insertions(+), 7 deletions(-)

diff --git a/drbd/drbd_sender.c b/drbd/drbd_sender.c
index 010756c57..cad194a25 100644
--- a/drbd/drbd_sender.c
+++ b/drbd/drbd_sender.c
@@ -441,8 +441,9 @@ struct dagtag_find_result {
 	u64 dagtag;
 };
 
-static struct dagtag_find_result find_current_dagtag(struct drbd_resource *resource)
+static struct dagtag_find_result find_current_dagtag(struct drbd_peer_device *peer_device)
 {
+	struct drbd_resource *resource = peer_device->device->resource;
 	struct drbd_connection *connection;
 	struct dagtag_find_result ret = { 0 };
 
@@ -452,9 +453,19 @@ static struct dagtag_find_result find_current_dagtag(struct drbd_resource *resou
 		/* Sending data and sending resync requests are not
 		 * synchronized with each other, so our peer may need to wait
 		 * until it has received more data before it can reply to this
-		 * request. */
-		ret.node_id = resource->res_opts.node_id;
-		ret.dagtag = resource->dagtag_sector;
+		 * request.
+		 *
+		 * That only holds for a peer we replicate our writes to. A
+		 * peer we do not replicate to, such as a sync source that
+		 * became Outdated, gets neither our writes nor our dagtag, so
+		 * it would wait for this position forever. Do not depend on
+		 * our write stream then. When replication to this peer starts,
+		 * the state change sends it the dagtag (see send_dagtag_work).
+		 */
+		if (drbd_should_do_remote(peer_device, NOW)) {
+			ret.node_id = resource->res_opts.node_id;
+			ret.dagtag = resource->dagtag_sector;
+		}
 	} else {
 		for_each_connection(connection, resource) {
 			if (connection->peer_role[NOW] != R_PRIMARY)
@@ -499,7 +510,7 @@ static void send_resync_request(struct drbd_peer_request *peer_req)
 
 	inc_rs_pending(peer_device);
 
-	dagtag_result = find_current_dagtag(peer_device->device->resource);
+	dagtag_result = find_current_dagtag(peer_device);
 	if (dagtag_result.err) {
 		change_cstate(peer_device->connection, C_DISCONNECTING, CS_HARD);
 		return;
@@ -1650,7 +1661,7 @@ static void send_ov_request(struct drbd_peer_request *peer_req)
 
 	inc_rs_pending(peer_device);
 
-	dagtag_result = find_current_dagtag(peer_device->device->resource);
+	dagtag_result = find_current_dagtag(peer_device);
 	if (dagtag_result.err) {
 		change_cstate(peer_device->connection, C_DISCONNECTING, CS_HARD);
 		return;
@@ -2600,7 +2611,7 @@ int w_e_end_ov_req(struct drbd_work *w, int cancel)
 		}
 	}
 
-	dagtag_result = find_current_dagtag(peer_device->device->resource);
+	dagtag_result = find_current_dagtag(peer_device);
 	if (dagtag_result.err)
 		goto out;
 
-- 
2.50.1 (Apple Git-155)

