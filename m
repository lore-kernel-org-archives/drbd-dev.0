Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916678;
	b=O1ZQJ5leB8z598zd1LeZtAtgl0gjXqgyUrHHW9Ujmw1fv7+oIZIjtY5N2zHk6uZdWJ1c
	 REoOI5ADurQfnx95hGA2T0UAPVkQG7dLpCkSM5wmLa4KfKEyM2slGHd3W+PL9M6JgnuTU
	 qiNXQfbXbCmhE9/ElbP+859ftuspyNoWBbr9iUjzXrAnnglapvPNTp1NmkEjVl+0HDv9V
	 m0FsdosAGk5TpNUvK68y7wCjWE1Zy2CP1wBXWj3fV+cGIEcECy8sE9zcG1y7ij8LXJaap
	 f5RqXoNAq65VgU6ywmV0KYYVxYvPLiZq22fU3tNlnaoLwrrNlRmBIdQbw0VsVPwOVcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916678;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=f997XQoVKXciInSbJlxoza7MNb5reFBjJDpL+C3hkxk=;
	b=KdUesK3NCFJztSdjaCw2dZZgoiioT3gaS5AKxXMLQ1D4N6vGZX2MT7qJemPKVVxv/dwz
	 hhg0g4OtwPScOl1G8WrX4/mFWi9us2yEFP+xpltrEByx1cQq+fjw96a2M+YK06Thg8o34
	 Ji0/xR0DjUWNY527fpsjNx4Nd8hhV0ePL3sKwOcjuJpVly18PQBr06Nd11VIfZnKHu55s
	 qDQtXRC77qsd+fIo9RDPq1HF5vICQsUO7I2aMBAlS1nL+2Rw6kD8wByp8imHC8tAgWcXa
	 5IT+8nK8DYIA/igm/i/W9XeUClOLUct9raCRh1fZqKLuvDJDgQuaVVcp9dkMm5EjZqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="YZOCW+4/";
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA718606A31D
	for <drbd-dev@lists.linux.dev>; Thu, 10 Dec 2026 15:31:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA718606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=YZOCW+4/
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38190551625so3531108eec.1
        for <drbd-dev@lists.linux.dev>; Thu, 10 Dec 2026 07:31:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796916677; x=1797521477; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f997XQoVKXciInSbJlxoza7MNb5reFBjJDpL+C3hkxk=;
        b=YZOCW+4/KuWsZLVBmNGjMJ50pDNOPKtod/2PlwDQfqvTjW/YYHBmYdWodg24Dp/6cQ
         MET6wLdrmWEJbPr0k3Bzi7TTJexKRlI1JXd+E8G3pSvQW/dwSgF2wdjhRBqbPTN/gdFw
         Cflyfunorvzg/gK4ltpEuU15BaecRM2NbRRulmrAch0KIdTg/TwIOPnwTn0n6p7bxhXW
         bBoI5Ff0iow7DFbG83hzhVR5/M3/x/m60KHYl2UPUWrG1Yx0VoUhqNbiwsDlbYJE/KqU
         DIJkOMnDtLakf4UW9T4LnQa8ltRIq5FnvBsSvB2nU2jsup14BrNy6n/aX2VxtGTeJsO9
         f+7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916677; x=1797521477;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f997XQoVKXciInSbJlxoza7MNb5reFBjJDpL+C3hkxk=;
        b=F4Q3t7wj+1YFSvMYsyRKX35MLEg8CSX+huGILP1+T/TlTlWSdD6dvETKpbNT8IN6TN
         KE4d1mBoxImwpIsMyulhRWe14SzU27FKHkShCc7SnYaLEZ+OPvLQ/HHaoUCTLDWmFGsr
         iZ1U/lWbDMUdxoNWJOd/TgQa8VCWM14lmOczWcIKcgCzz1UItdaiVnwe4QjnUtadpzxz
         85Yvj+F7eJI35UCc19JpVeW6KtpKqI98CkWbkHRAYlHvUAuu9mJ8fCciYe7+xy1Jn42P
         NuWns2gzf2FgJi3bjB7fkQHuZXC6DG77+T8rSGbmY2cbFxfwf3tgrFRVYHlw0e2Wvb7T
         nDrg==
X-Gm-Message-State: AB4q+uFAk51Ri2PyRsvqaBiRY5zdXYbycAZk1nIO5V2IP7WlTQjErIug
	x+RPU4qrIH4DJe3v4SMewTNtgOahy1Yeuh4doge1Pxq+U+A6V6Y2TF00FYzKcadcqF0=
X-Gm-Gg: AZFdTZenTYcns0MADbE5/CRV+wSD7XLP3CgO8DdavOaVhbRbgKBfOVZbs7uFnWh6NzS
	bX+Ek0uVirDm1I/qzAjjy9ikX01TmRHaTU2lPwp1EuEXvBh5ECThtMjY7yt44RdXUo7TxQnooo6
	x/3KTHo9hwR15ucsmMf3v5gKThcrplgLzebOem8/7x1eX2q6GSjFr/9XOdTF3WExmP2XRMV7c8c
	itzlSWZzCzMhFr5Z7qFDZdYJfNccYjJgOChemF14vbtGuDMhJCX/Ks9rhE2au36IAGQ2Lbqr+IA
	znzG/M1HnigOPFCmySMvMXFmzzev0wxMSqF23rbxU9ohZpAXTxnMCOfUraFRiOmWPmUuSz9x5cu
	xITQphGfOkrD/ugzm6SFRQBt8lcNzGOSQiu5bCJtEu/Xb7OIKVfUR+lVB7TCaD8RrzVFvzzBZTz
	dO679X1J8xjrCUq47tOMx2xac6bi+Qf8x9uEVDZfO6BQFhdCxh1Wyyu3HA/QESZBjCOEMaKViqN
	qCBrRHURSjCrFnXW+CTzI1JsEkMMqaatWqvWNOwZK+xj4cRRltrRCkv3DTUy1axEdEeQakD1ji8
	5MWyBn+N72qTnZhM4YqABMnjWqF2sn7UQLxw75PSKpXww3pD0GZT1MPqRHYkHAUztv893rOher9
	DGxJ/eWjIZYv81wq0JOQz+IsbhWrhauzMzu/t4ts6I6YGL3M3
X-Received: by 2002:a05:693c:8642:10b0:387:465a:8e77 with SMTP id 5a478bee46e88-389bc58f6f4mr6277516eec.16.1796916676750;
        Thu, 10 Dec 2026 07:31:16 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6bacesm20879415eec.13.2026.12.10.07.31.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:31:16 -0800 (PST)
Message-ID: <9ec4ebda-1c3e-4af6-8f68-98116523943e@kernel.dk>
Date: Thu, 10 Dec 2026 08:31:15 -0700
X-Mailing-List: drbd-dev@lists.linux.dev
List-Id: <drbd-dev.lists.linux.dev>
List-Post: <mailto:drbd-dev@lists.linux.dev>
List-Help: <mailto:drbd-dev+help@lists.linux.dev>
List-Subscribe: <mailto:drbd-dev+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:drbd-dev+unsubscribe@lists.linux.dev>
List-Owner: <mailto:drbd-dev+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1] drbd: fix use-after-frees of disk_conf and rs_plan_s
 in chg-disk-opts
To: Binbin Deng <18983559317@163.com>, philipp.reisner@linbit.com,
 lars.ellenberg@linbit.com, christoph.boehmwalder@linbit.com
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20260922150104.156635-1-18983559317@163.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20260922150104.156635-1-18983559317@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 9/22/26 9:01 AM, Binbin Deng wrote:
> drbd_nl_chg_disk_opts_doit() installs a new disk_conf, drops conf_update
> and then keeps reading from the old and the new object. A concurrent
> receive_SyncParam(), which runs from the receiver thread and serialises
> on the same mutex, may install another disk_conf and kfree() the published
> one as soon as conf_update is released.  Its synchronize_rcu() does not
> wait for these reads, because they are not inside an RCU read-side
> critical section, so the object can be freed while it is still being read.
> 
> BUG: KASAN: slab-use-after-free in drbd_nl_chg_disk_opts_doit+0x16a8/0x18b0
> Read of size 1 at addr ffff888100d84950 by task drbdsetup-84/100447
> Call Trace:
>  <TASK>
>  dump_stack_lvl+0x53/0x70
>  print_report+0xd0/0x630
>  ? __pfx__raw_spin_lock_irqsave+0x10/0x10
>  ? drbd_nl_chg_disk_opts_doit+0x16a8/0x18b0
>  ? genlmsg_put+0x12f/0x330
>  ? __pfx_drbd_nl_chg_disk_opts_doit+0x10/0x10
>  ? __nla_parse+0x24/0x30
>  ? genl_family_rcv_msg_attrs_parse.isra.0+0x17a/0x290
>  genl_family_rcv_msg_doit+0x1e0/0x2c0
>  ? __pfx_genl_family_rcv_msg_doit+0x10/0x10
>  ? __pfx_cred_has_capability.isra.0+0x10/0x10
>  genl_rcv_msg+0x419/0x6d0
>  ? __pfx_genl_rcv_msg+0x10/0x10
>  ? __pfx_drbd_pre_doit+0x10/0x10
>  ? __pfx_drbd_nl_chg_disk_opts_doit+0x10/0x10
>  ? __pfx_drbd_post_doit+0x10/0x10
>  netlink_rcv_skb+0x11f/0x350
>  ? __pfx_genl_rcv_msg+0x10/0x10
>  ? __pfx_netlink_rcv_skb+0x10/0x10
>  ? __pfx___netlink_lookup+0x10/0x10
>  genl_rcv+0x23/0x30
>  netlink_unicast+0x5f5/0x860
>  ? __pfx_netlink_unicast+0x10/0x10
>  ? __pfx_sock_has_perm+0x10/0x10
>  netlink_sendmsg+0x70a/0xba0
>  ? __pfx_netlink_sendmsg+0x10/0x10
>  ? selinux_socket_sendmsg+0x8c/0x270
>  sock_write_iter+0x405/0x4a0
>  ? __pfx_sock_write_iter+0x10/0x10
>  ? __file_has_perm+0x30f/0x410
>  ? folio_add_new_anon_rmap+0x254/0x5d0
>  vfs_write+0xa4b/0xcf0
>  ? __handle_mm_fault+0xd1a/0x1e30
>  ? __pfx_vfs_write+0x10/0x10
>  ? fdget_pos+0x53/0x4b0
>  ksys_write+0x17c/0x1c0
>  ? __pfx_ksys_write+0x10/0x10
>  do_syscall_64+0xf9/0x540
>  entry_SYSCALL_64_after_hwframe+0x77/0x7f
>  </TASK>
> 
> Fix this by caching the values needed from the disk_conf objects while
> conf_update is still held, and by waiting for a grace period before
> freeing the previous rs_plan_s.
> 
> Fixes: 813472ced7fac ("drbd: RCU for rs_plan_s")
> Signed-off-by: Binbin Deng <18983559317@163.com>
> ---
>  drivers/block/drbd/drbd_nl.c | 12 ++++++++++--
>  1 file changed, 10 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/block/drbd/drbd_nl.c b/drivers/block/drbd/drbd_nl.c
> index b77f901fc3ef..f34ed481217e 100644
> --- a/drivers/block/drbd/drbd_nl.c
> +++ b/drivers/block/drbd/drbd_nl.c
> @@ -1657,7 +1657,6 @@ int drbd_nl_chg_disk_opts_doit(struct sk_buff *skb, struct genl_info *info)
>  		old_plan = device->rs_plan_s;
>  		rcu_assign_pointer(device->rs_plan_s, new_plan);
>  	}
> -
>  	mutex_unlock(&device->resource->conf_update);
>  
>  	if (new_disk_conf->al_updates)

Please look at your patch before sending, this hunk does not belong in
here.

-- 
Jens Axboe

