Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798576363;
	b=Inu38u90FoNTD6PxrkxjTlwc5E5jqKAAFgMA37XOdM56AECyC2qwuqEsZNtpIWU7pP8O
	 qMi6wPT8N98sDGhqw/b13YsYGkxzSsvdboH9JOzn45mRSCmvC+LonJxZrUzWAeaEVFxnt
	 uJjgOwIEu48KhfsOCE2lwWUO0sumjN8Tx0NC0m/7oODIfkRbEGTEbuCldMP422IH7j7GM
	 JhUGsX4+gnAHC43WLjjxFjHrIWHmMt+KDiuYl6xginRoTkmxPvCVPZI+FRqgHk1s1pEYX
	 TwD2TsXIVUcRyyEAAckfn3kue8dSnuQZZ866dJKI/Nxqv/3+XzWd5BGPTuIttVcLxRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798576363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Otmb6NzkMULd8nvAwfynGCc8U/ILudlC94C0LYwg2rs=;
	b=g3fLiQ1Bn6x8HroA3qsgCt8+S5PCSF/JJpLLxjOUb1sbfqx8Vh6LdAZLIbMF7LmB1Q3Q
	 RLul4nFRyVNYn8MD1FqOBUUlsXhIKa6Vvx7sGP584W/ASoG53lQHF+f8WdOWPjcbrnSFA
	 ID2VtcNq/2FHxBDTHx3ajnf5U94ARxngJ8pWZAmyxGijNCrn+TiLm82mOfHp+4CORUXO1
	 QbWk5+OBtS/XJwPUkb17Z03YrxZ8liS4aN0IS5nlmVDrUVV6aUEUhoUhDIu16754099ja
	 TazcjvI/YnPCArhSAO2nXsuPsfQKtrgKF0aOdUiTO48KByDcZDT1ZxCdNCuSY3BXoog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RuLhI3Rv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0734E606A683
	for <ipsec@lists.linux.dev>; Tue, 29 Dec 2026 20:32:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0734E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RuLhI3Rv
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-866a9a463b2so3278425a34.2
        for <ipsec@lists.linux.dev>; Tue, 29 Dec 2026 12:32:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798576361; cv=none;
        d=google.com; s=arc-20260327;
        b=M1yYtOKzFTEXzfTIAj5V6TWGNqGcncsqZBsQ0MtpLI+N9/+ckbc8lPCkugfWfdneSA
         JivzbxawgsAC79PRLqFEoSVTmjRh3mtfQBuCOoLXQI7pd3Q4GNn3qSjeCcEC3dv8hpPd
         AdAYgh5DHS91jNSGI94Q38JWmflCc21DN2/RQLDsWbOYe4R/0GZoFcCD/CALLEvgJfvh
         Ce1+lipZ04annZ1hDnJcT8J3n5ZKl9A4YJ9rNwGsRJX5KmzjWay5G4+2rd9ZCtq6Rl1M
         narj+tPM9kyHasEx2Gk60rlyOoYMWd5g+FjLy6LR99BPNH0/AePqE1h6Tv+6HffGQiEG
         RM1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Otmb6NzkMULd8nvAwfynGCc8U/ILudlC94C0LYwg2rs=;
        fh=CA6V2IjWvOi7GO9Af6xsmB5COtKXf/8bwFqbirXHjJw=;
        b=Ic8OD/Ld3XcN5epnnj/Jo92O5r/JLYPAi3plqD9WzfoqCKJn/JGmSt2e3y3j2rIs09
         jShBd+ckYiRX17TK6x48QxrN+0ljd6WdWbtnVTrpdUnQdvG+nZ8QYKrdJhcQMrirJZ2p
         CqvcoAYS/ndttYJAgym3F9S+ghFluJfwcVY/nKotoH6XFQcCTY1iwLjoYUXgxkfLNoe8
         w27LhPaHY4Ej+lXsD64AnihAbP+19r4KPxs0OEg42A+6aovw1TKhJWrIK31b8JMKge/D
         qKl11tunURksOnVJXP9pTnMi7T1eo+Kt6ZpOU7sjE1S0Qn9m8rAec3ByOIKwvuOMeh0Z
         aZ/w==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798576361; x=1799181161; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Otmb6NzkMULd8nvAwfynGCc8U/ILudlC94C0LYwg2rs=;
        b=RuLhI3Rv05acvFJ7D9aI43pPUx8YYadPcVRfDLLZdmZoEqqP6ee7qZ2Ns1a5wuaQqj
         pKNx1YSVnEqbShFf7DX7C1FKMmiYiv/wDA6IYfd8sTDRaxf+qCT+Fn4UKbQEjndLsnxv
         wTK4JhEfd/fWLYLX+ruydLJjAk7cvVayKk5q5o3MTwYoQsi8c5bu6kCnqqraz8HOqCel
         H3xTs3SB1lYh8k6nZL3AU9SJEfQUYUXdwl9Z93zpYguGM2zvhxLaB/e9JacueHpyQMMY
         YVq3p++gBuWv+n7AbYQGXFTY2qGkTkqsayMHqRHKkhSJRwye90dYXzBWahrYCtoQcj77
         N6eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798576361; x=1799181161;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Otmb6NzkMULd8nvAwfynGCc8U/ILudlC94C0LYwg2rs=;
        b=XjN5HiPmEsKr2ku5EICeoOToqTZRAd3bYtmEyljrIZ1m74wl1YO/mBowx7zh1Z9v2j
         sKe9zObLm4oQ/9Ops/kSFm/GnneJCHuUq0RJzNnFm1cOlR5r+Zbcrs+5z/8GLwpYmRbO
         MyAZ8KvhTsuDmNztt+AEwOjtQkwvCyk0u9rQflysrpPNOf15yLKxqnq7YZIoTZLiQmLx
         Mxs15UgHqb5mvnqaNyORVPAy7DL77YDzUMI4JojSTj/ydsKB91aP/N1D4xSNiOEGwWXB
         JobYBWCWDrvp5nspRgeKfvCjK7DpS7T/HojIv7QnmQEAROB9iuGQpSOftPMg378kvZYA
         qbEA==
X-Forwarded-Encrypted: i=1; AL+hErEOl+KjZs7qhcjaX+96syrA1h80s0QjmnCVsKaB/5SkvqO7OW6YAq+m30aR0+uwCK67Ja9Lag==@lists.linux.dev
X-Gm-Message-State: AB4q+uFJW2cmXEbGXcgcMNepir0gOAs7gaFDH80vzr0D/c1bMYMIdEFn
	ahtjnWuBpMjorambDVCHrF4zxkHUyDH9zGvB8JCtXQbCJ932bPf+gy+uF5fgLro/dofKv8FECSK
	I2SeEEqOq6Nmfr9LvD3496wrJJMYK+dM=
X-Gm-Gg: AZFdTZfJviOP13bItFqazSZ2nWokqbnh2VpHgEw/ucHywLXbhrWFvCAV7aKGcmcFyed
	Rk+G8WEWqWGQMV+mDvo9YG8iNSa8NxxO6fJKEaRVyrBvzFuk8QnI9K4KR+JPjB3gvhrKXSAYW+F
	IDJwlVFGVOwyEZP/LAqE06BYUaYXDZmxOGCcMRa/rKVDQGRlEDc4KilkBU/BbmnPTyLKc9BfFMN
	siLROoR8zMwHOfx3F7/AUBo08HkBB3XSt6IVEVWODQ5F4gdKvzcim2gMoFQZWA2rDKIDChPqbSa
	QW1y5k+7Dv9jQNdBJwHqYpkEmPPdlvYsMPgkTe4BUOQTlOlmzsCbM7F46gvWEak1kHVvvpxayn0
	IJWeVgZJBbeaCmM9L7xm7aeSBH2itUHzOrDUGr9uME+RDBAEpnjdE7Ut6ncvlk3AhwpiXfGFWs4
	HyIgw5xOG0LC6R
X-Received: by 2002:a05:6820:1891:b0:735:5e86:a959 with SMTP id
 006d021491bc7-73ac5248e57mr20400789eaf.38.1798576360713; Tue, 29 Dec 2026
 12:32:40 -0800 (PST)
X-Mailing-List: ipsec@lists.linux.dev
List-Id: <ipsec.lists.linux.dev>
List-Post: <mailto:ipsec@lists.linux.dev>
List-Help: <mailto:ipsec+help@lists.linux.dev>
List-Subscribe: <mailto:ipsec+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ipsec+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ipsec+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261218072605.64955-1-devnexen@gmail.com> <179770319285.3147.13571522478618520266@kernel.org>
 <willemb.26ccdb186d41b@google.com>
In-Reply-To: <willemb.26ccdb186d41b@google.com>
From: David CARLIER <devnexen@gmail.com>
Date: Tue, 29 Dec 2026 20:32:29 +0000
X-Gm-Features: Aa3M54riFj40IdqGZiyM7L_nQx5ZLLV4NCvtqZEfkP9UHSo4OrG6mRqJd_pXRH0
Message-ID: <CA+XhMqzp-XkyNiWBbD3TbvbC7j=4J5KJ5ZmCRMLuc2FG2+c8vg@mail.gmail.com>
Subject: Re: [PATCH net] net: dst: release the child of an xfrm queueing bundle
To: Willem de Bruijn <willemb@google.com>
Cc: netdev-bot+sashiko@kernel.org, steffen.klassert@secunet.com, 
	netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	herbert@gondor.apana.org.au, ipsec@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, 29 Dec 2026 at 19:38, Willem de Bruijn <willemb@google.com> wrote:
>
> netdev-bot+sashiko@ wrote:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue(s) to consider.
> >
> > Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 0
> >
> > If you believe none of the issues are legitimate, please reply to each
> > issue of Medium severity or higher and explain why the AI is wrong.
> > If any of them are legitimate and you plan to respin, please let patchw=
ork
> > know by including "pw-bot: cr" as a separate line at the end of your re=
ply
> > (one such reply per series is enough).
> >
> > - [High] net: dst: percpu_counter UAF in dst_count_dec() during IPv6
> >   netns exit
> >
> > --
> >
> > > diff --git a/net/core/dst.c b/net/core/dst.c
> > > --- a/net/core/dst.c
> > > +++ b/net/core/dst.c
> > > @@ -99,17 +99,10 @@ EXPORT_SYMBOL(dst_alloc);
> > >
> > >  static void dst_destroy(struct dst_entry *dst)
> > >  {
> > > -   struct dst_entry *child =3D NULL;
> > > +   struct dst_entry *child =3D xfrm_dst_child(dst);
> > >
> > >     smp_rmb();
> > >
> > > -#ifdef CONFIG_XFRM
> > > -   if (dst->xfrm) {
> > > -           struct xfrm_dst *xdst =3D (struct xfrm_dst *) dst;
> > > -
> > > -           child =3D xdst->child;
> > > -   }
> > > -#endif
> > >     if (dst->ops->destroy)
> > >             dst->ops->destroy(dst);
> > >     netdev_put(dst->dev, &dst->dev_tracker);
> >
> > [Severity: High]
> > This fixes the leak, but it also means the IPv6 child route of a
> > queueing bundle is now released from inside dst_destroy_rcu(), and I
> > think that can run after the per-netns IPv6 dst counter is gone.
> >
> > During netns teardown, xfrm_net_pre_exit() -> xfrm_policy_flush() ->
> > xfrm_policy_kill() purges polq.hold_queue. Freeing those skbs drops
> > the DST_XFRM_QUEUE bundles through dst_release(), which queues
> > dst_destroy_rcu() with call_rcu_hurry(). ops_undo_list() then only
> > does synchronize_rcu_expedited(), which does not wait for queued
> > callbacks. It then goes on to ip6_route_net_exit(), where
> > dst_entries_destroy(&net->ipv6.ip6_dst_ops) frees the percpu counter
> > and clears fbc->counters. The rcu_barrier() in cleanup_net() only
> > comes after ops_undo_list() returns.
> >
> > When dst_destroy_rcu() finally runs, xfrm6_dst_destroy() drops
> > xdst->route, and the new dst_release_immediate(child) drops the last
> > reference on a counted IPv6 route (for example one from
> > ip6_rt_cache_alloc() without DST_NOCOUNT). dst_count_dec(child) then
> > calls dst_entries_add() on net->ipv6.ip6_dst_ops, and
> > percpu_counter_add_batch() dereferences freed or NULL per-cpu memory.
> >
> > Before this patch the child was simply leaked, so this path was never
> > reached for queueing bundles. Commit ac888d58869b already pointed out
> > the same gap for bundles with dst->xfrm set. This change extends it
> > to DST_XFRM_QUEUE bundles, which only need xfrm_larval_drop=3D0 and an
> > IPv6 policy without states. With user namespaces that looks reachable
> > by an unprivileged user tearing down its own netns, and it would
> > oops the host.
>
> This sounds plausible, that the bug is real, but the fix increases
> severity from mem leak to oops. PTAL.
>
> pw-bot: cr
>
> > Switching to dst_release() for the child would not help, since the
> > count is still dropped from an RCU callback after
> > ip6_route_net_exit(). How do you want to close this? Something like
> > an rcu_barrier() before the IPv6 route counters are destroyed, or
> > releasing the child outside the RCU callback? Either way I think this
> > needs to be handled together with the leak fix rather than after it,
> > given the stable tag.
> >
> > --
> > Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/pat=
chset/20261218072605.64955-1-devnexen%40gmail.com
>
>

Hi Willem,

Thanks for looking. I had a closer look and I think the bot is wrong
here: it missed that unregistering loopback already does an
rcu_barrier() in netdev_run_todo(), after the hold queue is purged and
before ip6_route_net_exit(). So the bundles are long gone when the
counter is freed.

I also tried it in a KASAN VM, tearing down 40 netns with IPv6 packets
still queued. No splat, and every bundle was destroyed before the
counter. Without the patch, all those routes leak.

Happy to send a v2 with this in the commit message if you prefer.

Cheers
