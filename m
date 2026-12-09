Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.96.220.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796801570;
	b=urVERnHnDXVpF2+FH8//z9fhscBBphmjca3A83rKdIXmwwMFBQ5BtyFU5K9HZ//57Ufg
	 /rUL4ssqEbJOWNRGtP+KUb18nlEhkwYPaK+ANNnXM+Xmd/PJFy/Wmlsot9LwwSdQGTmJy
	 tEMuyVzz661dXjhsVGPEeFihSD4jrDhEH1bZMvKFOdhMRw3prOZzfZdN2WlWuDPGpBhWl
	 QojxQR7xEF9dFZfu4ugPAKdPpR4WaBZxnZ009lD8jIscvgpVolHYMM5mLbeiLAY4tWhOX
	 V+U6gTle3ynq4adROAknWCBoVGA/oHt8oU6sxX9xzO5BE5K2sPorastOrzluOz8F3nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801570;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy;
	bh=oTLCZUlUmmv3v+kLq6pTaysUz1CZpfEpp9EwbheNJE4=;
	b=ldbIvu3hMrsstFmAUu5g5S0ECOpagxOwcSJXxnHvvth7LmaZUcL2A5MJd9To1zGqJqxI
	 9XdHxtGM6TDnA7v9pVfoszBWW1aq69cM44KzPftRBA/Vq0g85i5MkeRRGzN7Um6SuKJUw
	 x8UgMAxDfX6O6cUsEv9QZx4Zjf62AcpulaIk7eT5/QXbaIkGz61iWB/9fJgRhM22j3U61
	 UY2dHgnpOquATEYp5xxRp3CKV4cPZlEyQIZIGoEPgFnn9yVwggVqDjIb1ugUqshihHgpd
	 SNlO8m/YzHd88N4ATK8FgwxIKYReTuWEuUGhELwx5TqUaec6SSOxydHyGMM1xEFMTCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=secunet.com;
	spf=pass smtp.mailfrom=secunet.com;
	dkim=pass header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=UqqziRVg;
	arc=none smtp.remote-ip=62.96.220.36
Received: from mx1.secunet.com (mx1.secunet.com [62.96.220.36])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B5E1606A31D
	for <ipsec@lists.linux.dev>; Wed,  9 Dec 2026 07:32:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B5E1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=secunet.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=secunet.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=UqqziRVg
Received: from localhost (localhost [127.0.0.1])
	by mx1.secunet.com (Postfix) with ESMTP id 73129206D0;
	Wed,  9 Dec 2026 08:32:47 +0100 (CET)
X-Virus-Scanned: by secunet
Received: from mx1.secunet.com ([127.0.0.1])
 by localhost (mx1.secunet.com [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id YTOv3ipm_3il; Wed,  9 Dec 2026 08:32:46 +0100 (CET)
Received: from EXCH-01.secunet.de (rl1.secunet.de [10.32.0.231])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by mx1.secunet.com (Postfix) with ESMTPS id AAA742053D;
	Wed,  9 Dec 2026 08:32:46 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 mx1.secunet.com AAA742053D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=secunet.com;
	s=202301; t=1796801566;
	bh=oTLCZUlUmmv3v+kLq6pTaysUz1CZpfEpp9EwbheNJE4=;
	h=Date:From:To:CC:Subject:References:In-Reply-To:From;
	b=UqqziRVgQeC0M2eTSn9QbmGnZJFqwbMtM6ZmBjfMIRX/tWqiqtjI167BE0EwNNPAZ
	 qGed85cA8/rDe7aiMhW1NMudW6XUQ10nferDqMLJx5Ao6zgeBAV8AWoPpxs5BaHhF4
	 sBOoBTe5Sjdi7sJzRaxE/uskVqsIXA2+v3idUV7BYtaERF+Rk12/a2eSfR1RiTUvcP
	 Y1rr3O/GNTHqtdH7DunCmpzPNxqwhysFQrpGdYK4EFd5mtFl/QCsH+Xz9lSPDcdJ3L
	 fsZC04BbLzYQY7Qw9zCW4BBdwJaCAcCaRVdzlxI6sTpdetXU2cBTs35M/rD4DZ5ik2
	 M4IxeZqXMbmSA==
Received: from gauss4 (10.182.7.102) by EXCH-01.secunet.de (10.32.0.171) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.49; Wed, 9 Dec
 2026 08:32:45 +0100
Received: (nullmailer pid 2786131 invoked by uid 1000);
	Wed, 09 Dec 2026 07:32:45 -0000
Date: Wed, 9 Dec 2026 08:32:45 +0100
From: Steffen Klassert <steffen.klassert@secunet.com>
To: Andrii Tereshchenko <opensource@andrii.net>
CC: Herbert Xu <herbert@gondor.apana.org.au>, "David S . Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn
	<willemb@google.com>, Simon Horman <horms@kernel.org>, Christian Hopps
	<chopps@labn.net>, <netdev@vger.kernel.org>, <ipsec@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>, <security@kernel.org>,
	<stable@vger.kernel.org>
Subject: Re: [PATCH ipsec v2] xfrm: iptfs: don't modify skbs it doesn't own
 when aggregating
Message-ID: <axkEHXJ1OrfDnEYK@gauss4>
References: <d6f4d771-7235-460b-9a6d-dc2348a24f83@mid.andrii.net>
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
In-Reply-To: <d6f4d771-7235-460b-9a6d-dc2348a24f83@mid.andrii.net>
X-ClientProxiedBy: EXCH-02.secunet.de (10.32.0.172) To EXCH-01.secunet.de
 (10.32.0.171)

On Thu, Nov 26, 2026 at 07:43:24PM -0800, Andrii Tereshchenko wrote:
> iptfs_output_queued() aggregates inner packets into the first skb,
> writing to its shared info and relinking frag_lists. But a first skb
> can share those with someone else: a clone (the original TCP keeps
> for retransmission), a frag_list shared without cloning (skb_cow(),
> pskb_copy()), or a nested frag_list (conntrack). The result is memory
> corruption, a CPU-hanging list cycle, or leaked skbs:
> 
>   skbuff: skb_over_panic: ... len:-340 put:-340 ...
>    skb_copy+0xfc/0x180
>    esp_output_head+0x38a/0xb40
> 
> Aggregate only into what IP-TFS owns: unclone the first skb, send a
> first skb that has a frag_list on its own, and stop at a following
> skb that has one. Nothing is un-nested any more, so
> iptfs_rehome_fraglist() goes.
> 
> The two frag_list cases were found by an AI code review agent after
> v1 was posted. The patch was written with an AI coding assistant and
> reviewed by the submitter.
> 
> Fixes: 0e4fbf013fa5 ("xfrm: iptfs: add user packet (tunnel ingress) handling")
> Link: https://lore.kernel.org/all/179171627713.434549.11629734394381610294@kernel.org/
> Cc: stable@vger.kernel.org
> Signed-off-by: Andrii Tereshchenko <opensource@andrii.net>

Applied, thanks a lot Andrii! 
