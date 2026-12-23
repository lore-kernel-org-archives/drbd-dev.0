Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798035189;
	b=LKokldciLhkqkCpvWJkJLk7+TyxaOkwJHoI/5wWD9LF9sbRKPvfGlwTwI9VLWzysy5ie
	 cADuzwpA7MjHbKBEOtfTo9JOfrk5U+Ss+HT70y6sz+hg4627U0j8Jztma8lRsDfPqlACK
	 4cPTLKCWUBdDxJyt9ujTE0ow3ijOeXPihXvPYPlErAr1LbBpNfnV2fLZUnlpQXHxmDMj/
	 cec2eziHlZm/0YOxy4R2KAf1ZZb/Tl2EYwRzX70xKWuJOF8Ppu0klGAAx9QSwsYZj2ncy
	 tq9butDMdYYhZzUMnJdmD/aEmlfwn/LEOdcFkcTKWq8BOl4cPZ6V1Ada63h7o057lpA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798035189;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=hWd832aN8INwYDK8DQD19V2WinL6fpxxH6o4/s9xSio=;
	b=1bxIoaaLG2GL33PKiyAQ3lxjqvm9hzeMOPJSY54aHrpBdFAKzpMiVqE7bhXEFWCMheWJ
	 vC8O6i47BqWYvpA1Urtkpvbq1KrPFICe/a3GEhBrFpxbCYQp9yNU2PRkmUtm7A47lBHcK
	 SBS9yNJ2KDtwFKQyN2OaPWdZk05zE2O8rkUPEj9s/uaA0jvYpsX3FO13g6uyQ7d23rW9+
	 BhgON4QGQOslk4Tpy5ZSoObE5QdBw3HZSPjqKusNs/kR3lTemKvzOEdOFCH98WvzdxKrv
	 +BiU3NX2aTrZBIUeLILRSZffvziL10uMfYukjDOFUdGwPp7uw4RB8AXy74eWYCzbsgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=FVSdlBGL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28842606A33B
	for <drbd-dev@lists.linux.dev>; Wed, 23 Dec 2026 14:13:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28842606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=FVSdlBGL
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6d1cbe8fcb0so2096257a12.1
        for <drbd-dev@lists.linux.dev>; Wed, 23 Dec 2026 06:13:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798035187; cv=none;
        d=google.com; s=arc-20260327;
        b=ixaB+4fhUbDvWq4xR4vPBKUzNWCmr4nuiMv11X52UFvsSjmX6YRzuMKUg/D8Gq/amM
         0XaFxgUjMsffqIsSmft+5uaA83pd50eByoZ22IVbuU+xvr2AeuSElpCEEf+CKphXzSPf
         Zwzk5fSgzgq996i0nqWaRFvCJWcw4g5uCGXNKnA0YQMckcNQEDglY1Va3xncLhqCDDKq
         cRhkiMczSwPF5wB0uOkOZRXt7NNqI+PcVq8XvOmfo04850ZbEYp6UpvwExOKk5KFL3lN
         RJUdKKswdQwf87+mywHMg8WeVweBvFjRE1EQEuQRvtaW7FwFzcMhHKcRrxnOezawflNB
         NcEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hWd832aN8INwYDK8DQD19V2WinL6fpxxH6o4/s9xSio=;
        fh=ujEUUDX+Xku5kFd7WpDdtDN6TVN5YN5+eoott1U8lqc=;
        b=eWTb3UC4uVs4/ZEgKHssrIk/QQAouPQ7C8gTt5htu8zWFZEcqRy8PFS1IxOclAFz/b
         ufYdc8bs2vn/Ih7nfK2PEbp45kfkYpraR871d1DjQNIW4CA+HJ0gqlsJdsJwyBdckXRW
         aewRjSIIgbKmz+8Zd9XEndWBAr9AitjKKWg9wBWlDERYNIMSRe8GhqZHJVV7CxUGn8hf
         bV/5TY6/mAkMEMuCR2FIJIpcd7LZGOFzkPDONzRpbPwvJBbunoP7NoENxBL0lJwATWRd
         PFbQFD+Dr/5SUahaomzVCsgCBHDcSuw2t2rYAU1g9zbR/pwL/0oGPevY3yeSyyRMhteG
         kYuQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798035187; x=1798639987; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hWd832aN8INwYDK8DQD19V2WinL6fpxxH6o4/s9xSio=;
        b=FVSdlBGL+x6nVp8mQFK/JZG7Zg9punnf8eHH3y3zh5o7mt0mb9ud/QXl7+HUhD2REJ
         XXXdneDC6Pt6WPFwPrke8PWrxSDUE2qROUW89PHdDTM4khPLtOrBnwJr4MHnprLeDLTR
         /teZorUIevVVhm2PerpOqiuWtfPIjhdcQQcivyNhG/UItpu+Xm6HTJ9wLOs7xZe03W2V
         gQ0nf6EXHie/6ySGTm7cLXijkJukKJjzFPJ+pKKOd2pd2o50FQgjGkylmOneiLz4bGqV
         bkIAPXVQP5atkYd0QT1AHyDy+2XvJuMW30NLzEfAnigIVeufHP/hDxB/nKMTCBIMy/9F
         WphA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798035187; x=1798639987;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hWd832aN8INwYDK8DQD19V2WinL6fpxxH6o4/s9xSio=;
        b=WPXSqYLrLT/7tZjC1PDksHwRvaDkfNZEfKG4Lzinc5e4RXSPftm2LM7kbYsOu++Zjq
         RiFqn/UsYysN1jritkH+d2TRP+138gobGQbOKrUjYqsjHEd/5WfHy2BCR3asQi7x4gu/
         jHS1InbqeAgpRSgHnQ0RyUh9IO1Rzam9IWrHwF8Xgci98owlcg4w/TorCjhyQTHjrAHC
         9cbW7DzJjj4UugfdkeL9KLw3FvGPUo2GhZhL9ajj159HjTFYQktROaRh5fg985gd1QI1
         1d89br/n0foKIXcFSPBi6gpJ8wu3VY+xjIIFmTKoVZJwR0W8XUUSDw3yps74a6+lxPb8
         tXlg==
X-Gm-Message-State: AB4q+uFp2Np3MaewOLTicWKISO68E5iBqWfBv6pc7X7tUFN9amksFxY7
	gc5CTDlSnUlNeHrOq9ympAfOecKs4LAtv46wIMIkzfcXy49eg9wCVH2F2PQZ8TwnQa4489GfwCl
	8i8Yz0WhEzK8Oon5HV8/tU3Tw0UUSxKmlcu0p0ceEzg==
X-Gm-Gg: AZFdTZcDnFazA30RJc6bdwpi3QroSp60vC8yUTrr5ug9FDBcGbusJdniFLDCpHpPqrO
	dZLSYx38wU2sMhsEITCwZoIJKrNzyL91Y9uBkcHP3JdATA9xpgrLQUnyiC6NVJYLweDfG1sIGvh
	Yp8vIIEkpZj+0nd7ZCbkm+HdnTZEf4aP2ye3x2fM5YQU6nCy9KJslAr0n6DSPwIZzjzRsebEyGk
	blHeNcmYw7QIsJ3DNgv+3Fpaf3GmJbWd+pCubcKnLZhhePrD0sfLOWFmFEg3fv6+6ouyJBKFigC
	7RntxgUDimZfWuRX9O2TV5dEqPxZuhGWlcRG5GdPRtQ7Zby95y9C35hwv8LT+ylFcZ8xjqnX1eJ
	tuu4AMWceXVad44lLEX4siwbW64piAzoFqQxnB5iO8bwIKydIi84tVlZqbgNiABRuearSZZb6pn
	iKYl8axtJIj5UnIM0eO8xgYmZKDhZ8zsmzPRvHPfhh
X-Received: by 2002:a05:6402:3554:b0:6d4:80f0:1f65 with SMTP id
 4fb4d7f45d1cf-6d480f020acmr1339739a12.45.1798035187175; Wed, 23 Dec 2026
 06:13:07 -0800 (PST)
X-Mailing-List: drbd-dev@lists.linux.dev
List-Id: <drbd-dev.lists.linux.dev>
List-Post: <mailto:drbd-dev@lists.linux.dev>
List-Help: <mailto:drbd-dev+help@lists.linux.dev>
List-Subscribe: <mailto:drbd-dev+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:drbd-dev+unsubscribe@lists.linux.dev>
List-Owner: <mailto:drbd-dev+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261215171832.82908-1-yevgeny.kazakov@uni-ulm.de>
In-Reply-To: <20261215171832.82908-1-yevgeny.kazakov@uni-ulm.de>
From: Philipp Reisner <philipp.reisner@linbit.com>
Date: Wed, 23 Dec 2026 15:12:55 +0100
X-Gm-Features: Aa3M54rayJnm3vEnmyZGmKugzBdF4JY1y57SL4f4hAdCNBFpmen_Gf5YkkWHMQE
Message-ID: <CADGDV=UANwKgYwSLEqn3SE4YZabr+1abDxqq308PgQxaO57mOg@mail.gmail.com>
Subject: Re: [PATCH] drbd: count only rs_in_flight for the last reply of a
 stopped resync
To: yevgeny.kazakov@uni-ulm.de
Cc: drbd-dev@lists.linux.dev, lars.ellenberg@linbit.com, 
	christoph.boehmwalder@linbit.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Yevgeny,

Applied, thanks. It is commit a52e30acb616 on drbd-9.2 and will reach
master with the next merge from there. It will be part of 9.2.22 and
9.3.6.

https://github.com/LINBIT/drbd/commit/a52e30acb616

Best regards,
Philipp


On Tue, Dec 15, 2026 at 6:18=E2=80=AFPM Yevgeny Kazakov
<yevgeny.kazakov@uni-ulm.de> wrote:
>
> Since commit d2a7fd360d33 ("drbd: drain a weak sync source before
> resyncing"), the reply that completes the outstanding resync work of a
> peer device that no longer makes requests queues resync_work, and
> w_resync_timer() then clears resync_active. Nothing else reliably does:
> the resync timer is only re-armed by make_resync_request(), which runs
> only while the peer device is SyncTarget, and rs_depth_resume() only
> queues resync_work for a checksum resync that was deferred at the depth
> bound.
>
> Commit fba426dde661 ("drbd: count resync work parked at the depth bound
> as outstanding") changed the test in rs_sectors_came_in() from
> rs_in_flight to drbd_rs_outstanding(), which adds rs_sect_parked. That is
> right for a SyncTarget that paces new requests, but it also applies to
> the peer device whose resync check_resync_source() just aborted. A reply
> that arrives after the abort, and after the
> drbd_cancel_conflicting_resync_requests() call there, is written via
> drbd_conflict_submit_resync_request() and may be parked at the depth
> bound before rs_sectors_came_in() runs for it. When the last reply
> arrives while any write of that peer device is parked,
>
>         rs_sect_in >=3D rs_in_flight + rs_sect_parked
>
> is false and no work is queued. When the parked writes are submitted
> later, rs_sect_parked drops and nobody evaluates the test again. If the
> resync timer armed by the last SyncTarget round already ran before that
> reply (it then kept resync_active, since replies were outstanding),
> resync_active stays set on a peer device that is Established, and
> drbd_select_sync_target() keeps the resync from the Primary in
> PausedSyncT without a resync-susp reason, until the next connection
> loss.
>
> Seen in a 3 node test (DRBD master, 4 resources, 20 ms link delay,
> c-max-rate 100M, c-fill-target 1M) after "My sync source became a weak
> node, aborting resync!": the drain in check_resync_source() completes
> with rs_sect_in =3D=3D rs_in_flight, rs_pending_cnt =3D=3D 0, backing_ee_=
cnt =3D=3D 0
> and rs_sect_parked =3D=3D 0, and resync_active is still set minutes later=
.
>
> w_resync_timer() only compares rs_sect_in with rs_in_flight, so for a
> peer device that is neither SyncTarget nor VerifyS use the same test in
> rs_sectors_came_in(). SyncTarget and VerifyS keep counting parked work,
> and keep polling with the resync timer anyway.
>
> Fixes: fba426dde661 ("drbd: count resync work parked at the depth bound a=
s outstanding")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yevgeny Kazakov <yevgeny.kazakov@uni-ulm.de>
> ---
> Hello,
>
> first a disclosure, so that nobody has to guess: I am not a DRBD or
> kernel developer and I do not know this code base. I run DRBD with
> LINSTOR under IncusOS, and I hit resyncs that stayed in PausedSyncT. The
> analysis, the test setup and the patch below were produced by Claude
> (Anthropic AI agents), working in test VMs that I provided. I read the
> results and I can reproduce the test runs, but I cannot vouch for the
> fix as a maintainer could. Please review it critically; I am happy to
> re-run any test you suggest, and if the approach is wrong I would
> rather learn what the right one is.
>
> Symptom
>
> Three diskful nodes P (Primary), S and X, protocol C, one resource of
> several in parallel. X returns and resyncs from S (SyncTarget) while its
> link to P is PausedSyncT ("connection dependency"). The P<->S link is
> cut for a few seconds, S becomes a weak sync source and X logs:
>
>   My sync source became a weak node, aborting resync!
>   repl( SyncTarget -> Established ) [abort-resync]
>   ...
>   select_sync_target: want node <P> but resync_active on this peer ...
>
> The resync from P to X then stays PausedSyncT. resync-susp shows no
> reason, nothing is pending or in flight, and it does not move until the
> connection of the aborted link is torn down.
>
> Cause (from reading the code; please check)
>
> See the commit message. resync_active of a link that is no longer
> SyncTarget is cleared only by w_resync_timer(). The only event that can
> queue that work after the last resync timer run is the last reply, via
> rs_sectors_came_in() -> drbd_rs_all_in_flight_came_back(). Since
> fba426dde661 the comparison there includes rs_sect_parked, and the
> un-park sites do not re-run it.
>
> Tests
>
> The setup is Debian 13 VMs (kernel 6.12.121+deb13-amd64), 3 per cluster,
> 4 resources of 900 MiB each, 20 ms netem delay, a writer inside the
> resyncing range, and an nft drop of the P<->S link for 4-10 s at 20-80 %
> of X's resync. The natural rate is low (about 2 % of iterations), so for
> the main comparison I used a debug patch that pins the two timing
> conditions (fire the pending resync timer right after the cancel step in
> check_resync_source(), and hold post-cancel resync writes of a
> non-SyncTarget link at the depth bound for 2 s). That patch is
> instrumentation only and is not part of this submission.
>
> - master 4eb852686, forced, 20 iterations per arm:
>   without the patch 12 wedged links, with it 0 (Fisher exact p =3D 4.5e-5=
).
> - master 4eb852686, natural, 100 iterations per arm:
>   2 wedges without the patch (both with the same instrumented path),
>   0 with it. Not significant (p =3D 0.5).
> - 9.3.5 (GIT-hash b85d6fd4), forced, 20 iterations per arm, two seeds:
>   without the patch 8 of 40 wedged, with it 0 of 40 (p =3D 0.0053); per
>   abort with replies still outstanding 8 of 11 against 0 of 11.
> - 9.3.5, natural, about 90 iterations per arm: 1 wedge without the patch
>   (same mechanism), 0 with it. No power for a 2 % event.
> - No oops, WARN or error in the 132 patched natural/forced 9.3.5 rows.
>
> The patch applies to master, to 9.3.5 and to drbd-9.2.21 (git apply
> --check). Not done: checkpatch.pl and a sparse run (I did not have the
> kernel tree set up for it), tests with a real disk (all test volumes are
> partitions of one virtual disk), and any test with LINSTOR on top.
> Workaround until a fix is in: "drbdadm disconnect" and "connect" on the
> aborted link; the resync then resumed within about 30 s in my tests.
>
> Scripts and raw logs of the test runs:
> https://github.com/ykazakov/drbd-resync-stall-x20/tree/85bc27b
>
> One more thing I saw while testing 9.3.5, in case it is useful for a
> 9.3 backport: after the same weak-source abort, a SyncTarget got stuck
> because the sync source never received an ack for a resync write that
> the target had cancelled (the source kept three 1 MiB ResyncRead
> intervals, pending 3, and its own resync writes queued behind them).
> That is what bcf7167914e3 ("drbd: answer a cancelled resync write with
> P_RS_NEG_ACK") fixes on master; I found it only by code reading and the
> saved debugfs state, and did not run 9.3.5 with that commit.
>
> Thanks,
> Yevgeny Kazakov
>
>  drbd/drbd_receiver.c | 22 ++++++++++++++++++++--
>  1 file changed, 20 insertions(+), 2 deletions(-)
>
> diff --git a/drbd/drbd_receiver.c b/drbd/drbd_receiver.c
> index e319e13f..ec9d2484 100644
> --- a/drbd/drbd_receiver.c
> +++ b/drbd/drbd_receiver.c
> @@ -324,10 +324,28 @@ static struct drbd_epoch *previous_epoch(struct drb=
d_connection *connection, str
>  static void rs_sectors_came_in(struct drbd_peer_device *peer_device, int=
 size)
>  {
>         int rs_sect_in =3D atomic_add_return(size >> 9, &peer_device->rs_=
sect_in);
> +       enum drbd_repl_state repl_state =3D READ_ONCE(peer_device->repl_s=
tate[NOW]);
> +       int outstanding;
>
>         /* When resync runs faster than anticipated, consider running the
> -        * resync_work early. */
> -       if (rs_sect_in >=3D drbd_rs_outstanding(peer_device))
> +        * resync_work early.
> +        *
> +        * Only a peer device that makes requests paces them against the =
work
> +        * parked at the depth bound. Once it has stopped (weak sync sour=
ce
> +        * aborted, resync paused), the last reply is the only event that
> +        * queues the resync_work which clears resync_active, and
> +        * w_resync_timer() checks rs_sect_in against rs_in_flight alone.
> +        * Taking the parked writes into account here would skip that las=
t
> +        * reply whenever a write is still parked when it arrives; unpark=
ing
> +        * does not come back here, so resync_active would stay set and
> +        * drbd_select_sync_target() would keep every other sync target p=
aused.
> +        */
> +       if (repl_state =3D=3D L_SYNC_TARGET || repl_state =3D=3D L_VERIFY=
_S)
> +               outstanding =3D drbd_rs_outstanding(peer_device);
> +       else
> +               outstanding =3D READ_ONCE(peer_device->rs_in_flight);
> +
> +       if (rs_sect_in >=3D outstanding)
>                 drbd_rs_all_in_flight_came_back(peer_device, rs_sect_in);
>  }
>
> --
> 2.56.1
>
