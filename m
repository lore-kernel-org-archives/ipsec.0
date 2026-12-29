Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798573137;
	b=aTGTfFTtSMDKMwKC5OShYnUL4iJQttnvYyTqNKAnSlK8FPcrPBKqtljqWYs2tBkP9v2n
	 DR7e8NmpXEqckWhKBIXUARTQrTRp29Bm7nUrNTP6ciC7n7HjCk+m+gC6n8GC/3fB9UbBo
	 mFq1o9Mpn6KhK52saNQEVJh0fsVTQ7yj9liTEUpDOxrIUgyob1MUnp4+ZXXq2Litzl87b
	 RktOT7DqQnQCr8tTkl18p+In5HuBoM5t8ySv/SUJvlqgoxNhFB1alSILAxTwxBB5VcSE6
	 iMmQF/epncK+FlDKpSdRd3P2zWkwDwLOFDp6L71LvmCSnn2nY/xrjrkmvUMJY/ve+IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798573137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=0PPoM+CJGZoXx5C/Sho8kizpZJN00P/d8nB3wtiaHk8=;
	b=i9oiJv1W26MiqzAbTZXqbrvlPMw0MkyuSt2F4EkZbPl4g54Cm4lEOPscub/tpoM4+d4f
	 463uqmWv9mz4VFJbHGKST40emlJ4FFnfNWWClBnSHr5aDdeh9W17OsBGGxuP88mMBUqn/
	 6vpzRz9SWfJRVH9DfOq3iBScW63m62UrSR/5vBV8a+WxlWwJLDOjjbq8Ui2vOVpcpbG3D
	 uDpsXrML/pCPYFpjrCVixAFqRdSn1zs+q9qHvvGb15OEsd4Dw9Jt6PZ8ruQxYekkl+rUv
	 sRTumkhlemwshKKfvfLwVHPfjXrB8O4ihI7YkuWZWJYQMhMiVyQUjhDo/JCnu30OtwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=M6JTbTt5;
	arc=none smtp.remote-ip=209.85.219.69
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BEBD606A682
	for <ipsec@lists.linux.dev>; Tue, 29 Dec 2026 19:38:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BEBD606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=M6JTbTt5
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-92499e7d218so111074646d6.2
        for <ipsec@lists.linux.dev>; Tue, 29 Dec 2026 11:38:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798573135; x=1799177935; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0PPoM+CJGZoXx5C/Sho8kizpZJN00P/d8nB3wtiaHk8=;
        b=M6JTbTt5Ax0mZNQV/HzlwkgN4otZViWEyMJhVQ3IYcoVRJiuOzjRBXrnU7GZmT7m1F
         Futmr4K7ayPE6x2rrOwTKqiV/1wcqa81QLuSBkrbc2/5Hv4Y4h84rZO1N9Svidp2fBUt
         8coSUVRa70v5dtxOdxybx1/EFjdbatBUm5WACkj6P7ahaqhe6uDUe8O0GmUvR03hsIRm
         kdlSq94oEJBRRIZiYZkU6zbH+PweYxiIgsW/vA3f7b6uXKgZdv9UIaZeqcIwaH8JmN+e
         qhAvusLkWwpsoonrT1INs6Yvh/4DGfnL8OWo4u8aYwtsyfMRA+JEbp9mjQNvxXps5xGt
         PkpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798573135; x=1799177935;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0PPoM+CJGZoXx5C/Sho8kizpZJN00P/d8nB3wtiaHk8=;
        b=dEZW9/iAPfXZhxB3/66ixbfrJBakSaWByRdMSjrzszRbbwtE3AUsotc2zVJG72q0CE
         wxPB+7ia0OMjJYKxLCve539GKRgf2ehapdBYSTgBs8GRnE9Zkk7cl2Xubdujei+23zBu
         QR+1CO8rNAUJIOgvLn1WVNEbKQUd5+ZLUK2m/5fi4i4I91ZXM5/F2PdqxaQo8rKZgB8X
         yOCgD1M8+ECOTj9BQKYyhPk1AyOugsMP0iL5kimcVX6x7rnFIAZ8jKZZyERs21Kra1U7
         SKPE8DcJU3aKX/6TjUhvlt9yJD+vs68HrxpcwKLmuYCYSBQgdUXNK1ONRu8rObFFBRCs
         NjFA==
X-Forwarded-Encrypted: i=1; AL+hErEUV8Lz+lpIvbMqFix9mqB7Tz0prylm5GaMsBInPrYf1w93GkfLizictNe91VJd8fDxW8ASig==@lists.linux.dev
X-Gm-Message-State: AB4q+uHwWx8tDITvnp2Qs0G0bas6asw7ktaHyNwRYGadn7EjWfDrNDeF
	wMASbv4eY7bsoS8Hrv82RVrlwQI56t0E0yHoljm+mbg0OimvHO4gsIh8W73O/eed9Thypt0Ut86
	/su2kigpszw==
X-Received: from qtbnb9.prod.google.com ([2002:ac8:6549:0:b0:55d:45b5:2613])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:ac8:5d16:0:b0:560:2320:8ab3
 with SMTP id d75a77b69052e-5608f42f170mr396301341cf.3.1798573135289; Tue, 29
 Dec 2026 11:38:55 -0800 (PST)
Date: Tue, 29 Dec 2026 14:38:54 -0500
In-Reply-To: <179770319285.3147.13571522478618520266@kernel.org>
X-Mailing-List: ipsec@lists.linux.dev
List-Id: <ipsec.lists.linux.dev>
List-Post: <mailto:ipsec@lists.linux.dev>
List-Help: <mailto:ipsec+help@lists.linux.dev>
List-Subscribe: <mailto:ipsec+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ipsec+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ipsec+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261218072605.64955-1-devnexen@gmail.com> <179770319285.3147.13571522478618520266@kernel.org>
Message-ID: <willemb.26ccdb186d41b@google.com>
Subject: Re: [PATCH net] net: dst: release the child of an xfrm queueing bundle
From: Willem de Bruijn <willemb@google.com>
To: netdev-bot+sashiko@kernel.org, devnexen@gmail.com, 
	steffen.klassert@secunet.com
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	herbert@gondor.apana.org.au, ipsec@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

netdev-bot+sashiko@ wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>=20
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 0
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>=20
> - [High] net: dst: percpu_counter UAF in dst_count_dec() during IPv6
>   netns exit
>=20
> --
>=20
> > diff --git a/net/core/dst.c b/net/core/dst.c
> > --- a/net/core/dst.c
> > +++ b/net/core/dst.c
> > @@ -99,17 +99,10 @@ EXPORT_SYMBOL(dst_alloc);
> > =20
> >  static void dst_destroy(struct dst_entry *dst)
> >  {
> > -	struct dst_entry *child =3D NULL;
> > +	struct dst_entry *child =3D xfrm_dst_child(dst);
> > =20
> >  	smp_rmb();
> > =20
> > -#ifdef CONFIG_XFRM
> > -	if (dst->xfrm) {
> > -		struct xfrm_dst *xdst =3D (struct xfrm_dst *) dst;
> > -
> > -		child =3D xdst->child;
> > -	}
> > -#endif
> >  	if (dst->ops->destroy)
> >  		dst->ops->destroy(dst);
> >  	netdev_put(dst->dev, &dst->dev_tracker);
>=20
> [Severity: High]
> This fixes the leak, but it also means the IPv6 child route of a
> queueing bundle is now released from inside dst_destroy_rcu(), and I
> think that can run after the per-netns IPv6 dst counter is gone.
>=20
> During netns teardown, xfrm_net_pre_exit() -> xfrm_policy_flush() ->
> xfrm_policy_kill() purges polq.hold_queue. Freeing those skbs drops
> the DST_XFRM_QUEUE bundles through dst_release(), which queues
> dst_destroy_rcu() with call_rcu_hurry(). ops_undo_list() then only
> does synchronize_rcu_expedited(), which does not wait for queued
> callbacks. It then goes on to ip6_route_net_exit(), where
> dst_entries_destroy(&net->ipv6.ip6_dst_ops) frees the percpu counter
> and clears fbc->counters. The rcu_barrier() in cleanup_net() only
> comes after ops_undo_list() returns.
>=20
> When dst_destroy_rcu() finally runs, xfrm6_dst_destroy() drops
> xdst->route, and the new dst_release_immediate(child) drops the last
> reference on a counted IPv6 route (for example one from
> ip6_rt_cache_alloc() without DST_NOCOUNT). dst_count_dec(child) then
> calls dst_entries_add() on net->ipv6.ip6_dst_ops, and
> percpu_counter_add_batch() dereferences freed or NULL per-cpu memory.
>=20
> Before this patch the child was simply leaked, so this path was never
> reached for queueing bundles. Commit ac888d58869b already pointed out
> the same gap for bundles with dst->xfrm set. This change extends it
> to DST_XFRM_QUEUE bundles, which only need xfrm_larval_drop=3D0 and an
> IPv6 policy without states. With user namespaces that looks reachable
> by an unprivileged user tearing down its own netns, and it would
> oops the host.

This sounds plausible, that the bug is real, but the fix increases
severity from mem leak to oops. PTAL.

pw-bot: cr

> Switching to dst_release() for the child would not help, since the
> count is still dropped from an RCU callback after
> ip6_route_net_exit(). How do you want to close this? Something like
> an rcu_barrier() before the IPv6 route counters are destroyed, or
> releasing the child outside the RCU callback? Either way I think this
> needs to be handled together with the leak fix rather than after it,
> given the stable tag.
>=20
> --=20
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261218072605.64955-1-devnexen%40gmail.com


