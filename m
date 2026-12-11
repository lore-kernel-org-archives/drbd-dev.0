Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000415;
	b=iRgSCzwYZeyanN07WTE2s4wlTkWJATWBhlyAEew35OG7Z0L5sEBeMKRhgnQuLvNcR2La
	 sHUS7LUjB52phudfwA+Y/dPq2liaD8zBMdXoq0SyHRCwPmgX6Lr0sGssAwNAHxxmJvDsc
	 1ZYnL/oKxGmML4npfzFOpVMcimduBxl8xLaKgrKhk2zWUcN3wr82wTqpJA7WYSS5NPvsx
	 snydJkM69GyMnC/1fMJjdGXFnlV3Bk8wrIetN3yXf2JH76ZOayKzfmqhhL1mCYJo7+NZh
	 WUWRFuFQe11gRC7kGNLY3k5HGoWqKstznBlYB5nJ00/ddYPhtvUUOjW2p53PbjtdDMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=V4vAgbDNm5GNHYNO9lZwGs68CHOdeEeEnuRUA+rvHUI=;
	b=gnGsV7QBqL0QbxZsHcAcJL3OFvlmk546v3GocMUMaeV7N5ndcFz03fP6yJ1pvQUB1FAJ
	 /Gt4pyXQIBoWzF8oRTZnSk89PFFu1r0mOViwKApaRHIXY5e+ifl6d+p+1nt4iawOsSMZH
	 RMdQCC2haIvE6MEwaay+qT1z2JmBEHTKwXIRLlTdOj80DJx0RTjLt6qkXuBr+EkROnTeD
	 kw49Ahyz7XxSGQHRUHFe5Szzw29j+Zhgppu8t25Z7Tx9b1kaeUuV9z9cOFwMiE7bDXSnU
	 Y4WWs64/6YhpLscCFmE9kRSp1UN3D9BxVRBQWqGFsaFxYbS7R8cWb3psPpKCaCTPH+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=Hs+ABo1E;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47F15606A33C
	for <drbd-dev@lists.linux.dev>; Fri, 11 Dec 2026 14:46:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47F15606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=Hs+ABo1E
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so9455075e9.3
        for <drbd-dev@lists.linux.dev>; Fri, 11 Dec 2026 06:46:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1797000414; x=1797605214; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V4vAgbDNm5GNHYNO9lZwGs68CHOdeEeEnuRUA+rvHUI=;
        b=Hs+ABo1EtoINH+Ex9LIzQhHn4aGJhYAki/NMa62iHfO9tuYsTVA8cREBO3rN+xKfHc
         nJRtIR+mJKfuiwYxDRHzd1MhJvrLp23FW8suc1jk/a6hM5WGbroNTrlCx0LZ0DQ4E90P
         WO0G9RGMRdg3FzD5tRqD2dUxtiAAw6On4cH1khn+L6jnRaTbEluHUEhfVBGUlfloPQNA
         a789dHUrGWz+Cf5sHKYOnXFn9XDn9DHWFfgd5ibx0fUf7Cwl3WW004mjYplodSvxE6K4
         v3PX6FrGJJB/83Ej6TKsCa3gCgSHA+4Ql3k10X+ohA2MKXtOSKHmDqCiN10ejEGBS+Ag
         Z6hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000414; x=1797605214;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V4vAgbDNm5GNHYNO9lZwGs68CHOdeEeEnuRUA+rvHUI=;
        b=MH0TZ7gSAT4IMe4Y2+E4WGxZUei64Sjlp6vmUXktkidESFKmEkn4z93ro/xuLN1/ey
         tR+9yOLxCop9aSwXkgWo1bVRD83mEJgYG6fNL0+awNKUMtYCQmw0oQAyCI8RW8fcshck
         IjK7TJQh+W23321MXQc/kK282tGaNzHcYQCV3KCngD9uehMOd9orBjGi/2BoGd07EaBS
         IR18ep9p1neCKsBj/y1bSuIFOuxFnwCjlFcUd3IiPardzg15GZJq4iM1LauF0Z7SGRNS
         5JIG6zqML+mRVmAAOIc2TpoZU5PLcfXCcPKORt9oPcjOZwdyLyZs4Sb+kicHsD518eOW
         abKQ==
X-Gm-Message-State: APuU4Z9uuilCvSk0D4p+LcIdI7Kxo0NYBc2ZE4NLJ7Miyr+WjWDtk+fQ
	aiIQNh2PScERvAJsuIb7wXltZR+nC8hdZwzxL5DQK7G1ml5HxsvjVnJ4zooLB12fQlE=
X-Gm-Gg: AZFdTZdO7gFuLMbVTqZvDlsXPV9tJ7/pIYWyjzl5ebsa/UTNWNfHvOFaa7xgO7fK77w
	Cd3XUGR4G81ZTEiG3QfE8GFMf2byx65IDUIj45+2cd6idEstccagkzmZ+JIizVBoHXayNuGKCRW
	1tkbADKzno3SFLHX/Joa1yHoYps7amXfPJhEIowbrKw+acpUA4hc4uSkofBgm//YGEbZXWKenJg
	7mONSKrmlPx/8CPNr3+LSETbI7Nz36TW+RTGMykTDG2V12Cd2N0+srzI4AGpXOGyjdMx98ES9am
	M+aSgvKml7kWxKdUdVzzjCJemjD/bBi5OMV1ZhiyQcTgYlLdPYFk2SDGmiAph0piy9j28RKLHO+
	5DYI+v6NbcNa1fl1CJpFeIVpdtzDpgmZjPa0i44RxpDJEE31p+AmqJ8TMrTW75zwBUGpCQrX65r
	cdDuhi8TxZMCRoKW9BNs/M7iSdihK++5Ktmw7L41ExTeifpm9SvLyesCldJFbNA/XGuphe9mCvu
	/8Eaylnfh4Y0vhtfcllmkG/oVOIbNi50pc1dWMvHOa3r0qSf380HOBEJvb5ClVn2w4LT6m2cDmT
	jZI/55sRyswp/3RjWt+DboXC7l6gvFxdOK7abLc4KItqQ4hKu2djacRHweAEUxFdlB6JNvXCLLS
	4l+4wef867778
X-Received: by 2002:a05:600c:5486:b0:4bb:56bb:1196 with SMTP id 5b1f17b1804b1-4bc27a33e47mr57378045e9.23.1797000413644;
        Fri, 11 Dec 2026 06:46:53 -0800 (PST)
Received: from localhost.localdomain (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b3450sm6391811f8f.12.2026.12.11.06.46.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:46:52 -0800 (PST)
From: =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Date: Fri, 11 Dec 2026 15:46:51 +0100
Subject: [PATCH 1/5] drbd: keep discarded packet size unsigned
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
Message-Id: <20261211-b4-drbd-7-5-1-v1-1-653c98cc796f@linbit.com>
References: <20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com>
In-Reply-To: <20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com>
To: Philipp Reisner <philipp.reisner@linbit.com>, 
 Lars Ellenberg <lars.ellenberg@linbit.com>, 
 =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>, 
 Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Weiming Shi <bestswngs@gmail.com>, 
 stable@vger.kernel.org, co+4618907cccdeffa@bugs.sh
X-Mailer: b4 0.14.3

From: Weiming Shi <bestswngs@gmail.com>

Packet lengths are decoded into an unsigned int, but
ignore_remaining_packet() stores pi->size in an int.  Values above
INT_MAX therefore become negative; min_t(int, ...) preserves the negative
value and drbd_recv() converts it to size_t, allowing the receive to
overrun the 4 KiB rbuf.

Keep the remaining size unsigned and clamp it as an unsigned value so that
each receive is bounded by DRBD_SOCKET_BUFFER_SIZE.

A KASAN reproducer reported:

  BUG: KASAN: slab-out-of-bounds in _copy_to_iter
  Write of size 32672 at addr ffff888027129000 by task drbd_r_r0/5002
  Call Trace:
   _copy_to_iter lib/iov_iter.c:197
   simple_copy_to_iter net/core/datagram.c:521
   __skb_datagram_iter net/core/datagram.c:435
   skb_copy_datagram_iter net/core/datagram.c:537
   tcp_recvmsg_locked net/ipv4/tcp.c:2846
   tcp_recvmsg net/ipv4/tcp.c:2949
   inet_recvmsg net/ipv4/af_inet.c:896
   sock_recvmsg net/socket.c:1159
   drbd_recv_short drivers/block/drbd/drbd_receiver.c:322
   drbd_recv drivers/block/drbd/drbd_receiver.c:331
   config_unknown_volume drivers/block/drbd/drbd_receiver.c:3624
   receive_SyncParam drivers/block/drbd/drbd_receiver.c:3671
   drbd_receiver drivers/block/drbd/drbd_receiver.c:5366

Fixes: 4a76b1612f35 ("drbd: Map from (connection, volume number) to device in the receive handlers")
Cc: stable@vger.kernel.org
Reported-by: co+4618907cccdeffa@bugs.sh
Assisted-by: LLM
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
Reviewed-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
Signed-off-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
---
 drivers/block/drbd/drbd_receiver.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/block/drbd/drbd_receiver.c b/drivers/block/drbd/drbd_receiver.c
index 9cc41bc07ae5..37ede990e714 100644
--- a/drivers/block/drbd/drbd_receiver.c
+++ b/drivers/block/drbd/drbd_receiver.c
@@ -3623,10 +3623,10 @@ static struct crypto_shash *drbd_crypto_alloc_digest_safe(
 static int ignore_remaining_packet(struct drbd_connection *connection, struct packet_info *pi)
 {
 	void *buffer = connection->data.rbuf;
-	int size = pi->size;
+	unsigned int size = pi->size;
 
 	while (size) {
-		int s = min_t(int, size, DRBD_SOCKET_BUFFER_SIZE);
+		int s = min_t(unsigned int, size, DRBD_SOCKET_BUFFER_SIZE);
 		s = drbd_recv(connection, buffer, s);
 		if (s <= 0) {
 			if (s < 0)

-- 
2.56.0

