Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.96.220.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796801658;
	b=fScl6ji7klC6+r+szLEPdP3zqmWR4FppRIeA4Fla2FRZCzX6VijV6IGHmO6TzzKIxiIG
	 APtSN1gcfUFwvggLZ84AhxzHjo/ruXR0w7dXdQggisS1trpb9VDSae2hfkLD2Eaiag/md
	 DA+feq180TTfIa1A6IBHzQsgfE1Cx1zPgYYr7KsQorLcVHkgEzqPLryaYUmGraT68UpjI
	 n0R08wRGZ8tkN5Ul+FSWPLnK3HnciLx6bmiT2kqgWzsRKuTuBDRW0Wbepu/C6SsIodTD0
	 ZO/OTIGsY0IrqH5AX1qxp2YQHpaMwmkWtFN6ikLHpXVLHI5hYBd6lyXekOBHt/cwXsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801658;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy;
	bh=UAl8wwqxjz8eAp2P3WepV7meklU4KfpGjrI6yeIm98s=;
	b=MyYccfcK5Y/xWgD6IChN37gZBhgN1LD4OWcReylR2DDCguz0wrnBFlA5IZfT5Sj7s1rn
	 Sb0YxButo+H9UHuqdnSfpQZMAVfctsEfnDi/pItNsAYBKyM+QuT9pcru8uqFJRLkWVulh
	 AimTDIiJlECDesU7tYZF3rpWq8deEgKCAToq5FmqC2qV4yCXkrEg2/a783GrORaDWRCuG
	 fciRlLLOzTj94p05QugmtnwoQ5dsFM36MSWsZfPYsJ0W6AIt01p3cLlG8JisbUGjX8Tkb
	 Qk7hF662nBu8buV9KOnxJp14s89T9/Q6WlkQjZvfB54fxDEap8DwXdRPYr4RTHxGiNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=secunet.com;
	spf=pass smtp.mailfrom=secunet.com;
	dkim=pass header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b="wK3+3SG/";
	arc=none smtp.remote-ip=62.96.220.36
Received: from mx1.secunet.com (mx1.secunet.com [62.96.220.36])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6857D606A68B
	for <ipsec@lists.linux.dev>; Wed,  9 Dec 2026 07:34:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6857D606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=secunet.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=secunet.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=wK3+3SG/
Received: from localhost (localhost [127.0.0.1])
	by mx1.secunet.com (Postfix) with ESMTP id A4F61206D0;
	Wed,  9 Dec 2026 08:34:16 +0100 (CET)
X-Virus-Scanned: by secunet
Received: from mx1.secunet.com ([127.0.0.1])
 by localhost (mx1.secunet.com [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id cYNox-Upq5HP; Wed,  9 Dec 2026 08:34:16 +0100 (CET)
Received: from EXCH-01.secunet.de (rl1.secunet.de [10.32.0.231])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by mx1.secunet.com (Postfix) with ESMTPS id 1CD052053D;
	Wed,  9 Dec 2026 08:34:16 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 mx1.secunet.com 1CD052053D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=secunet.com;
	s=202301; t=1796801656;
	bh=UAl8wwqxjz8eAp2P3WepV7meklU4KfpGjrI6yeIm98s=;
	h=Date:From:To:CC:Subject:References:In-Reply-To:From;
	b=wK3+3SG/8sINY2N1JH2MI+w1yjcwpdSq+2Obl1iwrw4Uoz07A308e316JWU0uKYLQ
	 s9e3SLS1MvtPhZ0Qv61hgknhgHl3PLBjWqHB2slp1dyp07qTvSViA39gkIaRygzlCf
	 hKSJ+JXdzYZAoFMmCrZBujJ+Hi+g5sW+/NF9tseQ3aHmrYrLRzq/NLwhSq+JF07vuP
	 ZLCDMdH4xc0W09TVNAETh/naUf7gJ0/nYTNKHmRHAwyPvVuur3LctX2SYv7fh0ovLY
	 7P8pbHekU9lkLCyDNXpgarxWS1SPKk2WDy28YMUqs4qfBzZ/155v9kxdFI2TM4s5MT
	 AoKKlg3u84huQ==
Received: from gauss4 (10.182.7.102) by EXCH-01.secunet.de (10.32.0.171) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.49; Wed, 9 Dec
 2026 08:34:14 +0100
Received: (nullmailer pid 2789657 invoked by uid 1000);
	Wed, 09 Dec 2026 07:34:13 -0000
Date: Wed, 9 Dec 2026 08:34:13 +0100
From: Steffen Klassert <steffen.klassert@secunet.com>
To: Kyuwon Cho <kyuwoncho18@gmail.com>
CC: Herbert Xu <herbert@gondor.apana.org.au>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn
	<willemb@google.com>, Simon Horman <horms@kernel.org>, Kuniyuki Iwashima
	<kuniyu@google.com>, Josef Bacik <josef@toxicpanda.com>, Alexei Starovoitov
	<ast@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>,
	<netdev@vger.kernel.org>, <ipsec@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH ipsec v3] net: free the socket policies when sk_clone()
 fails
Message-ID: <axkEdcxCpgY027i5@gauss4>
References: <179568863376.462699.9896914557163021386@gmail.com>
X-Mailing-List: ipsec@lists.linux.dev
List-Id: <ipsec.lists.linux.dev>
List-Post: <mailto:ipsec@lists.linux.dev>
List-Help: <mailto:ipsec+help@lists.linux.dev>
List-Subscribe: <mailto:ipsec+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ipsec+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ipsec+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <179568863376.462699.9896914557163021386@gmail.com>
X-ClientProxiedBy: EXCH-03.secunet.de (10.32.0.183) To EXCH-01.secunet.de
 (10.32.0.171)

On Fri, Nov 27, 2026 at 01:58:10PM +0900, Kyuwon Cho wrote:
> sk_clone() clones the parent's socket policies with
> xfrm_sk_clone_policy() and then its BPF socket storage with
> bpf_sk_storage_clone(). If either fails once a policy has been cloned,
> the new socket goes to the "free" label, which only clears sk_destruct
> and calls sk_free(), as the socket is still a raw copy of the parent.
> Nothing frees the cloned policies: they stay on the namespace's policy
> list and in its count, and the namespace teardown warns in
> xfrm_policy_fini().
> 
> __xfrm_sk_clone_policy() fails that way when cloning the second policy
> fails, with the clone of the first already in the new socket.
> bpf_sk_storage_clone() fails when memory is short or when the copy does
> not fit into net.core.optmem_max.
> 
> Free the policies in a new label at the end of the function. A failed
> filter charge still goes to the old one: xfrm_sk_clone_policy() has not
> run then, and sk_policy[] still holds the parent's pointers.
> 
> Fixes: d188ba86dd07 ("xfrm: add rcu protection to sk->sk_policy[]")
> Fixes: 8f51dfc73bf1 ("bpf: support cloning sk storage on accept()")
> Suggested-by: Jakub Kicinski <kuba@kernel.org>
> Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>

Applied, thanks a lot!
