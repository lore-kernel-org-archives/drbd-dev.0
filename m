Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798035103;
	b=Z9BtMXyo10q4do0H/4w4isu6SsB+nuxaLTXY9vvSk/3ZnfepUkOfTtEYxOwuLQrTMUbX
	 21+tkOSlqJLmG0WhahXSbGHtAodVLe9pEth9r2rFNu9HsnAHXy5z5P9lcxkQ1STJTr0gu
	 tlICjaNmMuDPooOBhRo74yAErOQm0j9GWlohkRlZDzhpElgQYdCdByTFkVTJ8Pl4gGfeM
	 IK5ujpadCaBVXxQRx58BOrSoGL0i2TntRW2IemollVHYkLlBUWLJ06UGAtdsNvXNexF4k
	 rkH/E8xT2Aght0gXTZPfy8B5/jRxbzae7P4K+/VpuvfRbdix8PWBaeUVHAsWBxOUGaA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798035103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=tnQ404RQzz3OU0x9xNi5wXgn7rDeCLkfFKk8Tjbp5mA=;
	b=piUQ9599DNb3sJkmhyJPk/9VCIHBJyselCSmIW7Xfyu/0VOqT03UnRLE7/3sDvAXKSa+
	 udmzwA1W2fUN7PJiYxtKKDxaFKzUB2pErAHLMxBuzEZF01xi+HMNxNBSbMPeuCoP3dXTK
	 AmcOtXlef0m05FcdA/jDifpQitWXreaUggTMym4vBfPXUh1XV0lUEiG6d9Oz+oqwAN1U/
	 NbSW97eQnb3tgfmtAGlCxb5rOm9hEaTQVBunCwV6b3Xdr2uSZ1xNZUtbgW28DcA681KvS
	 7yabx6Ap9wASHoHz7xDuyUIRkJvfop54A8aLwBRvnA73OGnzKD6ZwA+haXvi8IOx66g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=I6EjgxwG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58A6F606A31A
	for <drbd-dev@lists.linux.dev>; Wed, 23 Dec 2026 14:11:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58A6F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=I6EjgxwG
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6c8e6b96538so2010903a12.2
        for <drbd-dev@lists.linux.dev>; Wed, 23 Dec 2026 06:11:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798035101; cv=none;
        d=google.com; s=arc-20260327;
        b=T0LinnEGlkthIL6oTxscBE0zdIhGecN3Cqy7TDatLWsEXFciiv71q2gimrzJsSp3bM
         t+cmhJqVgvJ1DPmDVO2LITS7IyuiG64uqNm/JT0Wjh5czQR9yVK6WtgwvSoBchugoSPi
         kBgX2T7EzMzCN1bi7RwfYknLbl5qzuHBZKI8RhdGJDLEViBleu/0Ka1jzjiRL7Fnbz43
         IkeefHQjp+CxcR0ffymbPW2EJo4Np2Su3J4sOhfz7IlB4R1j+/CpEfqVU/HRuAb97Gwb
         ZXI6kHLHZfPUIuZiU5RyipGraDPnlXykYMYsbqxQC/C5uJJwMNGcXdxVu1ARBThFLg/S
         SGBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tnQ404RQzz3OU0x9xNi5wXgn7rDeCLkfFKk8Tjbp5mA=;
        fh=mwPhf02QS9aConr/84+C+j0YGlzx187dA3nPzO4/v6g=;
        b=IBwEMjaLkayzK3O5BkKLCD8KWty9rs51Qo7JrXxyxnZL4CplZEWJTUde+C430Ut2dV
         yITCfvNk69NcFSbONH8z1UgDMhJABezq3vTYRl1u6E+cfpg22dX8oo6ZrkWp+vkW5+Nx
         eML3DqeN/IWVchvZkjisGu3F+LmJ0jvoIrZyTBkFbwFWYn2LuVnI4l0ZqeTotJv7em8w
         XBU3ABUGuXLXStsgvne9p6yV7e/HvDLo/NxNfR6lP/ILQ7W+O11NI1CU0QpIJlUoj+0k
         h4dOIxanSlGIMeqAjXdDYYik0lIz0xuV4RCv0PJgTrHjFNjiHalXA8HME1FjA2XglT+q
         1brA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798035101; x=1798639901; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tnQ404RQzz3OU0x9xNi5wXgn7rDeCLkfFKk8Tjbp5mA=;
        b=I6EjgxwGRMEnlUWDDYeHPKxJTK9IaeNLF+dKzwWk7+TTFfuMVjRhrvbsjEa4jcLo+3
         xutnpxdXu3yGX7UyLDs3h/+DF3kCFxa2srNfgtZD5GN/++VdlL+m258St8rZXrPVj3N5
         BwyWhjDXJPd5bx82qutK82TYusb5SWy6QKa5uqCbICR5erLl16JNaudqF8m0Ph4MPweO
         JXS88DPlA7Y6jgXW5SaTreW0iSxuaABAwP0V+5T2VwkAyS5J8ChpxJ+iQT14lhHc0grR
         BLd6gZRAbxqFt5QcxVNH57HzZHrw01tuTHmwMznKxGuFfBD31W9Yhe00LV5O1mrK+wjI
         5wPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798035101; x=1798639901;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tnQ404RQzz3OU0x9xNi5wXgn7rDeCLkfFKk8Tjbp5mA=;
        b=nID4nI5bVAwpr1F1XmiNTDwW9sOtPUXPn1PkGdw51Ql3YA5pohvGRPiNbJnFjLnURS
         EgAcmmn/JT/FtX3S5cGpkgUzs2afyGoSgO1lMLHBHMlydHydNMWKCLvM0flqiCJkhOXQ
         +tRQOeg5AIzVYF/i5CKR/Q6H+MD1CHQ+7kNQDgWEyFTlYYbH2VjypIL9OY2Kl+nn8G+O
         MkbpDDKHO300lwB9R/cEio2W1/q4Kkii5/+ZW1rKlw+xY7vBSm6G7/KDzquBTmhRCVC/
         sQntZQqwYrdmk9G6AYpbQ6X5NBt+oaEeW1BgY/juxG2Y2vEV3vAqn1JnETDFTlUsejUg
         RG9A==
X-Gm-Message-State: AB4q+uGHtC6Cml9D+TBoGMsa65LvHYV/WmSPXYux65UMOry/587348O9
	OY5oLQyQgqtvEhmIDKUDwtEnr9iua8NxqqRkYTtqtgweZtNyTB5WYc8a6uJwgy8I0YuuKr1v3Iv
	HU4BsiHhVsvREBuCeDqt5tKhwQS/YwHoVLp77RqU5QyMOgyFgkzy+mQ0=
X-Gm-Gg: AZFdTZeLu7m1ry8D2afvoj8X5zj3PjpD6uTK39uxiKlnSaSS1J/2hNY4/RQpMu2sy3O
	QCYNvDp+VHivKzECCUeyY3fx5AkOGjzt78j4GzYow10WTPpHYffvBJE/IG9b/6jtUZN3UMw5ANR
	h/NlJNj6u4RxLeqx93rnBAWQfvOMAIr4G/SSzRAUsplEQJ8TL1ZUJ/OIdHAtJyDqu8z08u+l8PQ
	pPvSdDwu9C5JSbyYWBjKM9xgmNmXJ0gHn47begujnOhsTOyFOb7AuvWfNdeWXr/pOaMIAyPGMuo
	hqAF+IPdCyTucysWgIWtKk3fcXvIphweOkRQRDvC51pjrWqU+l6O6Rj0OF/g6D6+XdvUTc0jEDU
	NVOQUPbwwZHH4n1NjE6BfjzD7aS4TTYNFkMqhCBscrD+750eUf5Zr9aybg0HpY2T9M08f4nQ6tF
	oJa/s/XHoCOhp/eJt45GmcjXsMrKoLUZVml4jN0qspDDsxKKfkOWnGL6KW2traeg==
X-Received: by 2002:a05:6402:5024:b0:6d1:a505:bd62 with SMTP id
 4fb4d7f45d1cf-6d2ff4f0546mr3207925a12.24.1798035100250; Wed, 23 Dec 2026
 06:11:40 -0800 (PST)
X-Mailing-List: drbd-dev@lists.linux.dev
List-Id: <drbd-dev.lists.linux.dev>
List-Post: <mailto:drbd-dev@lists.linux.dev>
List-Help: <mailto:drbd-dev+help@lists.linux.dev>
List-Subscribe: <mailto:drbd-dev+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:drbd-dev+unsubscribe@lists.linux.dev>
List-Owner: <mailto:drbd-dev+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261214090631.17054-1-mattia@hidora.io>
In-Reply-To: <20261214090631.17054-1-mattia@hidora.io>
From: Philipp Reisner <philipp.reisner@linbit.com>
Date: Wed, 23 Dec 2026 15:11:27 +0100
X-Gm-Features: Aa3M54ou_VF6mzvwp5rLmVzUTb08jyf-tQ3UsbitA92deAO0LhY-s3i7v-gkNmA
Message-ID: <CADGDV=XC0DqcXN0Jw94o_dbsc1SS6mwZv8XvcMt0SJW0W8iokw@mail.gmail.com>
Subject: Re: [PATCH] drbd: hold completion for an unconfirmed generation only
 on a pending write
To: mattia@hidora.io
Cc: drbd-dev@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Mattia,

Thanks for the patch and for the analysis. Christoph has applied it. It
is commit 6861b1154ab9, on drbd-9.2 and on master. It will be part of
9.2.22 and 9.3.6.

https://github.com/LINBIT/drbd/commit/6861b1154ab9

Best regards,
Philipp


On Mon, Dec 14, 2026 at 10:06=E2=80=AFAM Mattia Eleuteri <mattia@hidora.io>=
 wrote:
>
> A protocol A write is completed as soon as the sender hands it to the
> network (HANDED_OVER_TO_NETWORK clears RQ_NET_PENDING). drbd_send_dblock(=
)
> still asks for a write ack when the peer is in a resync state
> (DP_MAY_SET_IN_SYNC implies DP_SEND_WRITE_ACK), so a P_WRITE_ACK or
> P_WRITE_ACK_IN_SYNC can arrive for a request that has already been
> completed to the upper layers.
>
> ack_common used to be a no-op for such a late ack. Since
> confirm-before-complete, if the data generation is UNCONFIRMED at that
> moment, it sets RQ_COMPLETION_SUSP | RQ_UNCONF_GEN. That takes a
> completion_ref (0 -> 1) on a completed request. NEW_UUID_CONFIRMED then
> drops it (1 -> 0) and drbd_req_put_completion_ref() completes the request
> a second time:
>
>   drbd_req_complete: Logic BUG, master_bio =3D=3D NULL!
>
> and puts the done_ref of the completion a second time. done_ref reaches 0
> while another peer still waits for its barrier ack:
>
>   drbd_req_done: Logic BUG rq_state: (0:8916000, 0:858), completion_ref =
=3D 0
>
> drbd_req_done() returns before it removes the request from
> device->requests. When the remaining barrier ack arrives, done_ref
> underflows (refcount_t: underflow; use-after-free, from got_BarrierAck ->
> tl_release), the request is freed, and its interval stays in the tree.
> The next conflict lookup dereferences freed memory:
>
>   general protection fault ... RIP: drbd_find_overlap+0x41
>   drbd_find_conflict <- receive_Data <- drbd_receiver
>
> Seen on 9.3.5 (Primary that had just attached a disk, SyncTarget of three
> peers, protocol A, on-no-quorum suspend-io, connection loss of one peer
> rotating the generation). The window is the few milliseconds between
> "sending new current UUID" and "rotated data generation confirmed".
> It needs the peer's ack to arrive after the local write completed, so
> it shows up with inter-site latency: reproduced on a 3-node test setup
> with 5 ms of added latency on the Primary, at the first generation
> rotation; never seen in 128 cycles without the latency. With this patch
> applied, 7 rotations under the same conditions with no Logic BUG.
>
> Fix this by holding completion only when the ack releases the write,
> that is when RQ_NET_PENDING is still set towards this peer. A late ack
> for a write that is no longer pending only records RQ_NET_OK, as before
> confirm-before-complete.
>
> The flag is tested under rq_lock in mod_rq_state() so that it cannot race
> with HANDED_OVER_TO_NETWORK on the sender.
>
> Fixes: 07e907d8 ("drbd: confirm-before-complete: hold writes in an unconf=
irmed generation")
> Signed-off-by: Mattia Eleuteri <mattia@hidora.io>
> ---
> Reproducer, traces and analysis: https://github.com/LINBIT/drbd/issues/17=
3
>
> diff --git a/drbd/drbd_req.c b/drbd/drbd_req.c
> index ce180958..ff15039b 100644
> --- a/drbd/drbd_req.c
> +++ b/drbd/drbd_req.c
> @@ -981,6 +981,15 @@ static void mod_rq_state(struct drbd_request *req, s=
truct bio_and_error *m,
>         /* apply */
>         spin_lock(&req->rq_lock); /* local IRQ already disabled */
>
> +       /* Confirm-before-complete: a completion hold (RQ_UNCONF_GEN) is =
only
> +        * valid in exchange for the RQ_NET_PENDING it clears. A late ack=
 for a
> +        * write that is no longer pending (protocol A write acked becaus=
e the
> +        * peer is in resync) must not re-arm completion of a completed r=
equest.
> +        */
> +       if ((set_local & RQ_UNCONF_GEN) && idx !=3D -1 &&
> +           !(req->net_rq_state[idx] & RQ_NET_PENDING))
> +               set_local &=3D ~(RQ_COMPLETION_SUSP | RQ_UNCONF_GEN);
> +
>         old_local =3D req->local_rq_state;
>         req->local_rq_state &=3D ~clear_local;
>         req->local_rq_state |=3D set_local;
>
