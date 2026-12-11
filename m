Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000420;
	b=T/fKHnSorjzeQUB8Or/ubDu4F5nGKl7xCbOZat/cfghgAX9t4NPjJvfEWdcDT5eYk0wj
	 Z6hyasIFpMhHkFZrBKHei0aRmXgugteyDGi8NyTL/qv5Uj46gTAh0HthTHmuYjyEyQy55
	 W3kdEF4RCRfTEGaRPoAOM5uuCmnxl1XYzjgYSc/2GLWYp8kLvSwOGNMdIH13OrJLxkpCT
	 +KPbEcitnU021xFeotxq42cnaFkRs6cK2RFlS0QS9B+Q/aBsbHqbXMpmx3Sd/6i4RE4eh
	 PFfo16EL0s+9QGDORQCwPybEDseYJc/NxbhRkmpJpk2bymbJGS4Zf1jSBcZ0TL4Yv4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=kUTTE2iY30VW+WJhI8ngIwM9XIUOv1FQb7/OnM+d+C0=;
	b=27UzBk7M/jL8Vv7jX56n5b9C1XZuysb7J/JF1NUBEaYk5Wc3Yo8xstuNByHSSGOleWEm
	 uaAf/T1YVjxWwrAY1wnmW0qwbISwuQeDj1vv2ldBx1tiTaN2DdU/gR7KLMABS7NzcfGlD
	 sH24cR4MtuMoyOGSzJ3bpC3M3C+AhhOHhWeaGvt6fBHUlxaw/eJ/Sml1oAuG33qTj5LJl
	 XAke6ZcAfQFSF3r7ZsSfBGdHIgENEh12gCx2O3GK98cbASgvrjXltJ/8SlesTSGbRvZqC
	 NkcKDJFTXK8zVQeDJzEuUCzsxyrovQBRiQEPn+mKz0vUGS9PW3ihTOxd3pDRg25qpnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=SWWuQtwD;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8E5260A2608
	for <drbd-dev@lists.linux.dev>; Fri, 11 Dec 2026 14:46:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8E5260A2608
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=SWWuQtwD
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so737509f8f.1
        for <drbd-dev@lists.linux.dev>; Fri, 11 Dec 2026 06:46:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1797000418; x=1797605218; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kUTTE2iY30VW+WJhI8ngIwM9XIUOv1FQb7/OnM+d+C0=;
        b=SWWuQtwDoIWFYp0zSJAkxSr8uaJOiVBBaGsQZutFrDCgbBOW3d7hJ6RtLVySRNVeLw
         auZGKYUGT4SX/OzVlRD6WPoLZ937GykioARMEBlsKHjSFLstY471pgvz0n1khVnv9gB7
         /TaMBgCFWXQGtMXYyhA+IeQ+ly5azGbfbUH5t6aVqYU90PGAZM4t+5FNaDiL8l8sxBNJ
         8ST2WlYizz3ryGucGoxG3WYX73YvfpGeuNhCkgrZHmdOAcNXmuWb6Xvb2iO9xlC1aHtz
         UNllTMzbwJrOjN568g7bobdzpVbfZPqMdRKbJ7CRBKdV5J5fA0Ez0uBQsSWeAuONc8xY
         wUKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000418; x=1797605218;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kUTTE2iY30VW+WJhI8ngIwM9XIUOv1FQb7/OnM+d+C0=;
        b=uGhQOcp+1qK29IXW0QX91KAZZMMNqwh2Wgfs0Yr+mTPFa4PMw0/9Tb/Fpoi795IOmh
         I4RP4/s6GRmnWh3jZVn2Ohd7ej7HK/2HCSTsPy58wZoY3f0OKBU2kbIhqyOtTrjUGvCQ
         bPSEArXZkETXNnbCb3lQ6bodDb+6io2pnebbkv4MXRD0wHkxAPI5WcQKlKtetV5q7/qF
         xtzozxUhDjQyEMVEjiraO4b9FfkU+lRcjbdO5DLq2ozSuGhyLQ0hUd3QFQOj8hsqhcfo
         Uzgzf5hl8caeMyQmnYtIMnKLUUT04chIuBEcNnAaDHqcRTNJuQZHtz+oxYxiZejLsMeF
         8ULQ==
X-Gm-Message-State: AB4q+uHSZiQNW/cwytjIIXlj+ySG+q+iw64h4MTf+YJd2fh/taPbb7Yd
	xdU1X2ffgNMUqNHBnoP+WLCv9gb4ASmlcKIx6IKKeannfQngLwHHOMcuw88EfriR53ELaSBjkjr
	doTxIRrE=
X-Gm-Gg: AZFdTZdCwtBOFeieHLeCoUZsVgdyZVHDb9FqB81fSLs5xIOYaWKmNUOW8pZAe0uet+1
	Wa3UUctjQ7ZvrMET3HcbzMuq0GLeVNeebTsDqsfXJPaadA4oOgfN3UmU9I3H3huA91+IdwI2Sp6
	S+exnzIPqLqAaW4MIn+RpOwpzkWxso4XD3m3iwsg+IbA6hbkwiiRI+tK+auUCzTSRtz4bDY2bOI
	6HUeJyKiVXiOgR07vTr8k+4gqnMu9WSjENKP6Vseo170S/k67mRZmvh/lRyMMrNf1PSClufjaAf
	ZHowBhMGNMcIcubCkcmL9foXd3XW6es+KqrxkCknbaIE8yeVr+25Huqslc+MBimRelGhpL8IbzY
	3pfF7BCAZeHuvCmuG8VqopQL/msCgYX3lGZIziPdDNw0VSYBXCY62rBf8Hw1ulMa9ah4eH2FSif
	T2VwpJZX3k6TPSKR+WGf399dY+BfWfRbQ5RvxUuseeH1Vq2o3VLhd3H8L3XFs2kjK298emiuIVB
	2bcLOJ2seki6lUz1tpkMeNCi3taeWAH7Zv972T+SjjniQ1+tNi+T7Ph4NJva+HoRe+AMmlEKobd
	FIbceqReC5YbgZxT+FZWgHwnvPX83pvYwi1wND+WnClNncM7SiQE2LEXuPVphK4mMa8VZghsoPL
	voG+VZhn6TSZY
X-Received: by 2002:a05:6000:2482:b0:4aa:bcd2:c3ff with SMTP id ffacd0b85a97d-4e33e3b6b4dmr5515931f8f.31.1797000418327;
        Fri, 11 Dec 2026 06:46:58 -0800 (PST)
Received: from localhost.localdomain (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b3450sm6391811f8f.12.2026.12.11.06.46.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:46:57 -0800 (PST)
From: =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Date: Fri, 11 Dec 2026 15:46:55 +0100
Subject: [PATCH 5/5] drbd: reject out-of-range sizes when draining data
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261211-b4-drbd-7-5-1-v1-5-653c98cc796f@linbit.com>
References: <20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com>
In-Reply-To: <20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com>
To: Philipp Reisner <philipp.reisner@linbit.com>, 
 Lars Ellenberg <lars.ellenberg@linbit.com>, 
 =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>, 
 Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Linmao Li <lilinmao@kylinos.cn>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3

From: Linmao Li <lilinmao@kylinos.cn>

drbd_drain_block() receives the peer-provided payload size through a
signed int argument. A wire length above INT_MAX therefore becomes
negative. The receive loop still runs, converts the negative result of
min_t() to an unsigned length, and may receive more than the single
allocated page can hold.

Commit bd910a7660d2 ("drbd: reject data replies with an out-of-range
payload size") addressed the same issue in recv_dless_read(), but the
error paths which discard payload data still use drbd_drain_block().

Reject negative sizes before allocating and mapping the temporary page.

Fixes: b411b3637fa7 ("The DRBD driver")
Cc: stable@vger.kernel.org
Signed-off-by: Linmao Li <lilinmao@kylinos.cn>
Reviewed-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
Signed-off-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
---
 drivers/block/drbd/drbd_receiver.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/block/drbd/drbd_receiver.c b/drivers/block/drbd/drbd_receiver.c
index ead4ce1b0952..4869434dc73a 100644
--- a/drivers/block/drbd/drbd_receiver.c
+++ b/drivers/block/drbd/drbd_receiver.c
@@ -1767,6 +1767,11 @@ static int drbd_drain_block(struct drbd_peer_device *peer_device, int data_size)
 	int err = 0;
 	void *data;
 
+	if (data_size < 0) {
+		drbd_err(peer_device, "Invalid data block size\n");
+		return -EIO;
+	}
+
 	if (!data_size)
 		return 0;
 

-- 
2.56.0

