Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239196;
	b=rzfd63O5Lq5Lp8ZFUrAYSODn6l0EB4tMxkUpsQM2fVbb6jOKlz8/FPvozTD/v8roXEjG
	 RmkJg97H34zwzGhjkdGaO/TwZ6EFXKby7LCNDcHmXK5EGHJ1ecQudb0NgWp08nCfv9nm9
	 xSqO9QP2PcVLNh77N3FLG5VlbBs2Ff65oZzlB64lthBqw6RI+zW0c9CDQVSIap5Jw62/N
	 pDH8Ypc+KNioetX0oTfOHErEhXDCZO8c+5YtX6mGzFFDa7GhyRDHWVFyNhFBzsRppM1ZC
	 W+9H4JN3ca2LUfmQ+/5Mwera3ozaCZzZitoGg2klAuMntMaKlVc6Y1duO9ERHOAbO9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239196;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pUfgpbRGo07WBJvTIr6wr5sHrC+8Dqle1o0eH/6n1wA=;
	b=SdiMcHOYB7+WMZ/C2SxtoirG3M9QwnRAzT+FSTN6FKOSEe8ZvyeRlAEHLbzp4EKrnuaT
	 rXaoKt3T1nW2D9B1f6tBGH3y541xboTgNU1AshsVQqKQh1hKZitzMuNojQbO1uqsDwJTL
	 nfAtacOb3mQtEA6AJRDwYpg7MLB1de093Oi777Eh0V43VG1RxJp8DUq+5K+Gw9eULJv7c
	 0b/5r7TZgRurwfYD2YZWjNNg/JAmEstk69Rp7P0ClXubhMClAR4O3mtDi0F2kZjK0hfSI
	 gUlitqhMSWxVhYDDk7MyHCgnky13uHzvdzUksfQaoDNfkMQSSM6BQD4zEV7hEJfsXpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hidora.io;
	spf=pass smtp.mailfrom=hidora.io;
	dkim=pass header.d=hidora.io header.i=@hidora.io header.a=rsa-sha256 header.s=google header.b=WbnUNFoI;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55819606A31D
	for <drbd-dev@lists.linux.dev>; Mon, 14 Dec 2026 09:06:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55819606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hidora.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hidora.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hidora.io header.i=@hidora.io header.a=rsa-sha256 header.s=google header.b=WbnUNFoI
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so1704084f8f.1
        for <drbd-dev@lists.linux.dev>; Mon, 14 Dec 2026 01:06:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hidora.io; s=google; t=1797239195; x=1797843995; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pUfgpbRGo07WBJvTIr6wr5sHrC+8Dqle1o0eH/6n1wA=;
        b=WbnUNFoIBirH/Stszgji6vkjSozZcMHZEbmZQrN5fqBDTm2Tl9bW484UiMDZBnmmy6
         KKK6nXaDoOXLCiBDB9ZNZm1Dr2Nd9Ubv75vTTkpYyMRDnf1LzaatSDc6zzM5iBf3Fz+N
         5/kQZMLj5O8h1MLILmF/GdoiJRgGi9QZm5nRWbpvLqRi4By7V9HNpI35KqZJF3/km/6k
         G1wT2FU4kKUx+PrHMn800DdRM6U2FB8PPanc4HUgOjTSqt/Omyni3RmIdMg5GRQ9g3Dz
         yHt6Q4mnDmynEV05iP9SJ/sqqhB/zLlC24zcrKxHPkxsuTq2OwLrBX3mqSUC8WWViEAd
         jMcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797239195; x=1797843995;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=pUfgpbRGo07WBJvTIr6wr5sHrC+8Dqle1o0eH/6n1wA=;
        b=PKZ7YgnfuV6Fkcae9mAL1ypGnidNFSfp3yFq7shZpEIm4DgyBSYd8ZlzkON7Tlm3F8
         KeMejpldZwNfQcX+J+CdpxyqyGU66NjTiyUqh+MQmEw4rZdkY8Eg9dPfpXpAgyOddKSw
         dErZzbOaLnEFzVt3/OHFHEDMBYLImSGSuoWTHvMC7A21Woz9y+8Kf5Ub/7katwjnaMNA
         Arxs7aSlN5VThCF8EgO8fP6DPTiBd/RSaRRneZqgYdV4FEOqfEowMGO7h2Oj6qvhf7+9
         wcnVR/6PHp0QyvMKRH/vSyhpbQNSBmv+1ry7yqVXmUvswhnrKTq/i+88Hz11Go+28tXV
         LCzw==
X-Gm-Message-State: APuU4Z++DC6t4rUCbJVbYQn4tubZh6WXXrYxy08+q9WNjrq7COH0WvMW
	C2cTv3w+82Q1fYjS6S9chBiJPVLKkC4km0x0aq9ygq/zE/AXIMXvVQM9cSAyxMYHC8ukU90IkQQ
	GiRJxPH8=
X-Gm-Gg: AZFdTZf350rgZLZ26Rp9sNbbhGZkwrfaFHnKP17r2nCHH8R6pPyBMsWJbD3cubjKQOR
	0lHX3boCxuVnmn5iL73gk1Y4AVU6TsXUM+qqI12px0e/drFrGeORUna3Z36gughJJGvx1hhj9PB
	G8fDsTTnbqhFMsqb1iee/UmLvQEVvSU1Z+RpvghuvuqP9zXbgoVTWmPFjfmfkx0qxK/H5IAq9mT
	70KhM9cjsi3qAAmUndgbmx7YpQzyKcOtUuXDnyK/3E/dVsUuIrgLrjnS5nGgcw8aQSu4cYy9f11
	2zpcg2Ys11O0/cUJa4RqgYjxMsZ3pHsqGYZl4CE3wTT9gIneZHZdgQyiJuIeZClWPgmBaDqnJCV
	WxU1J+2bkdjRi+ksBELNbT2Zdt6LSoVt/vqqRIjtg9o5omx5UkNEy26+CcDC5IuE/DSRXyBLhN/
	ZvfVQCQpwc5TJvj7GV7+WXF/t9u5xnBznKx4gaGwCQZ4+k6biMzg9jauF5H9Br8Zqj7qtOIELYi
	uZ3AW3A2j4Zonv44+PEJs5++boR1K36aQCAP0fXKOPirOwswVKixKXR7Lu3zttjESXPsDsn73iG
	9+qL/iLi6ioDZpOZzmDT5ntS2Jv+af0b6qCkiEP+tXtYB4a0C1HnoG+Mfobxp0QoEU1CH5IDTKz
	313+El1XzXzL58A==
X-Received: by 2002:a05:600c:1396:b0:4bb:5345:606b with SMTP id 5b1f17b1804b1-4bc34d5ff0dmr116404285e9.31.1797239194544;
        Mon, 14 Dec 2026 01:06:34 -0800 (PST)
Received: from macbook-pro-de-mattia.home ([2a02:21b4:3403:b800:4082:a7b1:ea6:bf2c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28ae4e83sm297202615e9.3.2026.12.14.01.06.34
        for <drbd-dev@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 01:06:34 -0800 (PST)
From: Mattia Eleuteri <mattia@hidora.io>
To: drbd-dev@lists.linux.dev
Subject: [PATCH] drbd: do not queue a canceled interval again in drbd_release_conflicts()
Date: Mon, 14 Dec 2026 10:06:31 +0100
Message-ID: <20261214090631.17054-2-mattia@hidora.io>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261214090631.17054-1-mattia@hidora.io>
References: <20261214090631.17054-1-mattia@hidora.io>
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

When a sync source disconnects, drbd_cancel_conflicting_resync_requests()
marks the resync requests that wait for a conflict INTERVAL_CANCELED and
queues them on the conflict submitter (INTERVAL_SUBMIT_CONFLICT_QUEUED).

The submitter, in drbd_conflict_send_resync_request(), clears
INTERVAL_SUBMIT_CONFLICT_QUEUED, finds the conflict, and drops
interval_lock. Only then does it remove the interval from the tree and
free the request. In that window the interval is still in the tree with
SUBMITTED, READY_TO_SEND and SUBMIT_CONFLICT_QUEUED all clear, so a
drbd_release_conflicts() over an overlapping range (a write completing
there) queues it again. The submitter frees it, then takes the freed
request off its list and processes it a second time:

  BUG drbd_ee: Poison overwritten
  Allocated in ... drbd_alloc_peer_req <- w_resync_timer
  Freed in ... drbd_free_peer_req <- drbd_conflict_send_resync_request
           <- drbd_do_submit_conflict
  general protection fault ... 0x6b6b6b6b6b6b6b7b
  RIP: drbd_conflict_submit_resync_request <- drbd_do_submit_conflict

Without slab debugging this shows up later as a corrupted drbd_ee
freelist (GPF in kmem_cache_alloc <- drbd_alloc_peer_req <-
w_resync_timer) or as a BUG in __slab_free from
drbd_conflict_send_resync_request. backing_ee_cnt is also decremented
twice. Seen in production on 9.3.2, 9.3.4 and 9.3.5, each time shortly
after a sync source went "Connected -> Disconnecting" while another
peer resumed the resync. Reproduced on a test setup by holding resync
requests in conflict until they are canceled and running
drbd_release_conflicts() on their range in that window.

The same unlock-then-free pattern for canceled requests exists in
drbd_conflict_submit_resync_request() and
drbd_conflict_submit_peer_read().

Whoever cancels an interval also queues it, and once the conflict
submitter has taken it off the list it owns it. So skip canceled
intervals in drbd_release_conflicts(): they never need to be queued
again.

Signed-off-by: Mattia Eleuteri <mattia@hidora.io>
---
Reproducer, traces and analysis: https://github.com/LINBIT/drbd/issues/174

--- a/drbd/drbd_req.c
+++ b/drbd/drbd_req.c
@@ -507,6 +507,13 @@
 		if (test_bit(INTERVAL_SUBMIT_CONFLICT_QUEUED, &i->flags))
 			continue;
 
+		/* Queued by whoever canceled it. Once the conflict submitter
+		 * has taken it off the list it owns it, and frees it after
+		 * dropping interval_lock: queueing it again would free it twice.
+		 */
+		if (test_bit(INTERVAL_CANCELED, &i->flags))
+			continue;
+
 		/* Verify requests never wait for conflicting intervals. If
 		 * there are no conflicts, they are marked direcly as
 		 * submitted. Hence we should not see any here. */
