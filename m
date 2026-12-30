Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.76.5.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611441;
	b=cKUY1m47ASz+7NN7RvXp+8OXgOMvO3Fcj47PLEVSnEOHVxDaSDKc9ZskaqDNy9aekzXy
	 PJsK1EQzqUO6hfslT2yw87RD1pqeke9HdpiEImYwzhXzOZDjRgLpeiPlGTqywm6VM0xZW
	 dDS4qRXEYCmoxpr2G5lwhlJ4ntHG4+s/8hJYqnwaGneHwXJq0iBDQRO5z5e4UX/F6S7XG
	 3O6uYpGmmXgNWbut0Ysq3uIdTUk9L0laRdW7YRiE839p2iFlz9YPKnjqxRMLbl9xbW4BT
	 ooDsTMRgmL7RhfqYy+qPOs2PYxkTBKS9GCL4tseGLNh7dsDQclDBPUfN9N12JJ+ZwCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611441;
	h=DMARC-Filter:X-MD-Sfrom:X-MD-SrcIP:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:DKIM-Signature;
	bh=IuXeTuwUy2km5qXCb11UMcToDixNeHAoX+WjzgqJdyo=;
	b=zXeZPnO4rDebFauJkQXNB8TjzsgNaSpljpg3oJu6TJu+ZzfWDfEQ09uD87KfIPvVACr/
	 BR9VI5jSzsfslmJzE9LhpFYA5eFae9kbai7zl5Nz2NDj+fP6I4OLZ53ZFN7bP1eA31g0N
	 OiIN4kJO9X2sZp6fOIu/x4kLA4UGWi9AHDWlHRjKoIsGS6O4PkabAcFUpzsBA53e4Z7GS
	 L5ksM3rzl/KHAWoWjKZ3LSeTFRruI3D6o/+NM/cvBWPobYbpcatMjQ1Cm+PvosDFauOc2
	 hBxUMCf2L/owLhWRTVPdiLfRBZ9W+mOZBQGkj7RReHZWL2tIrMtuEPg7YR+WG5zLAJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baidu.com;
	spf=pass smtp.mailfrom=baidu.com;
	dkim=pass header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=Q19UIri6;
	arc=none smtp.remote-ip=180.76.5.236
Received: from outbound.baidu.com (outbound.baidu.com [180.76.5.236])
	by smtp.subspace.kernel.org (Postfix) with SMTP id 36026606A697
	for <drbd-dev@lists.linux.dev>; Wed, 30 Dec 2026 06:17:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36026606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=baidu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baidu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=Q19UIri6
X-MD-Sfrom: lirongqing@baidu.com
X-MD-SrcIP: 172.31.50.47
From: lirongqing <lirongqing@baidu.com>
To: Philipp Reisner <philipp.reisner@linbit.com>, Lars Ellenberg
	<lars.ellenberg@linbit.com>, =?UTF-8?q?Christoph=20B=C3=B6hmwalder?=
	<christoph.boehmwalder@linbit.com>, Jens Axboe <axboe@kernel.dk>,
	<urezki@gmail.com>, <drbd-dev@lists.linux.dev>, <linux-block@vger.kernel.org>
CC: Li RongQing <lirongqing@baidu.com>
Subject: [PATCH] drbd: free the old resync plan after an RCU grace period
Date: Wed, 30 Dec 2026 14:17:05 +0800
Message-ID: <20261230061705.1899-1-lirongqing@baidu.com>
X-Mailer: git-send-email 2.17.1
X-Mailing-List: drbd-dev@lists.linux.dev
List-Id: <drbd-dev.lists.linux.dev>
List-Post: <mailto:drbd-dev@lists.linux.dev>
List-Help: <mailto:drbd-dev+help@lists.linux.dev>
List-Subscribe: <mailto:drbd-dev+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:drbd-dev+unsubscribe@lists.linux.dev>
List-Owner: <mailto:drbd-dev+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-ClientProxiedBy: bjkjy-exc4.internal.baidu.com (172.31.50.48) To
 bjkjy-exc3.internal.baidu.com (172.31.50.47)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=baidu.com;
	s=selector1; t=1798611437;
	bh=IuXeTuwUy2km5qXCb11UMcToDixNeHAoX+WjzgqJdyo=;
	h=From:To:CC:Subject:Date:Message-ID:Content-Type;
	b=Q19UIri6jRpreNvnzZmSpsw2kak1cddQEzi6I+iKZBUuPCBMbNQSp2AXbiMKJWxyi
	 u3vAQfL0+IlePxXHI/PUE0qi23mjNzS70OcxqCRnJIi4zjP9HBOUekpyqY1eVIqg6g
	 nchlVlu3B3MHZAj3vgLv74fFNsfiO8j6Px7ilNf72RrZtJYCx+kr1HH7RqSjXqY/bR
	 Hqax6Df9S5dMc7/Ivp8Q5ZpOcWjyJ1xtyJW8GQy0QmjaZ9Bq04G0RXSZWPTApHPov3
	 yDnqDFvFiVeZQ5m3YFaPyySFVi1jyUYY6YHI2d9WSgWjmUysRSGJ8wqedhHKoH4emX
	 tsgB1lHq7SpKA==

From: Li RongQing <lirongqing@baidu.com>

drbd_nl_chg_disk_opts_doit() publishes a new rs_plan_s with
rcu_assign_pointer() and then frees the old object with kfree().
Readers in the resync controller take rcu_read_lock() and both read and
write through that pointer (fifo_push/fifo_add_val), so freeing it
immediately can corrupt a recycled slab object.

Free the old plan with kfree_rcu_mightsleep(), the head-less variant of
kfree_rcu() that needs no rcu_head in struct fifo_buffer, so that the
object is released only after a grace period.

Fixes: 90c6c2914539 ("drdb: Switch to kvfree_rcu() API")
Signed-off-by: Li RongQing <lirongqing@baidu.com>
---
 drivers/block/drbd/drbd_nl.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/block/drbd/drbd_nl.c b/drivers/block/drbd/drbd_nl.c
index c0eae7e..2b89956 100644
--- a/drivers/block/drbd/drbd_nl.c
+++ b/drivers/block/drbd/drbd_nl.c
@@ -1688,7 +1688,7 @@ int drbd_nl_chg_disk_opts_doit(struct sk_buff *skb, struct genl_info *info)
 	}
 
 	kvfree_rcu_mightsleep(old_disk_conf);
-	kfree(old_plan);
+	kfree_rcu_mightsleep(old_plan);
 	mod_timer(&device->request_timer, jiffies + HZ);
 	goto success;
 
-- 
2.9.4

