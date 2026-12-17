Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.96.220.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797495394;
	b=4bxClb05oUbdiJHL8ypREvLthwh2/0CR9TcUv9cE/oYUHvxcBKt63NLvdJKA0QE5+41i
	 0R8R7yXpIiQv9BU1laVa/lmoK9QUmqSs/mnhFrM6XkFzF5YWmaYe0FxLjZbXZs33Z1ERq
	 351oaEKmttfkNyj3X/tGF2UfuG+U1mQV/uft5iA+lDLaGMxvYJpNdWLlkHEgz1gxX0318
	 lnTdFNZBgwATGzb4K9PfyzgRSx8dy8t4dD43FkT9rSGjY65dFj5K+5evL3/h/Nz84UjUa
	 dN//JQsXY1oABOGybZDXrWgD+WIiP5RlKr6n7x+4AB17E2WSCAahU2k4UXc5V+vCxlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495394;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy;
	bh=6RQUsRlOf1S0OyWLRg9sUacWkafhQFUwDSPqDltTlQ4=;
	b=InCJoa51WEu9TOEAFSz9dVP8zLxG7qEYphqnyVjGCjnYEQ7NmsgMvg5YTsKNnY1eyfeB
	 UnP0cTx4E27+RpkAOqKyRQwbJ4p8WORLPoRU2i2+e0nQyGoORfuG8lnWmxVNRcAfievkw
	 lm+ifnp0DXJHrp16yJFUR1wOkd87BEaWrZY3j4lse4cuCNgayitDhZJh/+Y9kTralGw4F
	 1n0zq8ZyLOItHIgbx4HWst9ZvxUy8Ib7ryG+3Gu2qWX6/HIUHtRqG6zee0oOK98H04XXI
	 iztsxof2W36+23RuInHJisyQ8BNpFXLslGf5I10MmFnXD3Xq5yameHtl5EKD21bpU8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=secunet.com;
	spf=pass smtp.mailfrom=secunet.com;
	dkim=pass header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=NvPUonWw;
	arc=none smtp.remote-ip=62.96.220.36
Received: from mx1.secunet.com (mx1.secunet.com [62.96.220.36])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C0FC606A329
	for <ipsec@lists.linux.dev>; Thu, 17 Dec 2026 08:16:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C0FC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=secunet.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=secunet.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=NvPUonWw
Received: from localhost (localhost [127.0.0.1])
	by mx1.secunet.com (Postfix) with ESMTP id D68DA20754;
	Thu, 17 Dec 2026 09:16:31 +0100 (CET)
X-Virus-Scanned: by secunet
Received: from mx1.secunet.com ([127.0.0.1])
 by localhost (mx1.secunet.com [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id sAtp9fG7K-bK; Thu, 17 Dec 2026 09:16:31 +0100 (CET)
Received: from EXCH-01.secunet.de (rl1.secunet.de [10.32.0.231])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by mx1.secunet.com (Postfix) with ESMTPS id E9451205CF;
	Thu, 17 Dec 2026 09:16:30 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 mx1.secunet.com E9451205CF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=secunet.com;
	s=202301; t=1797495391;
	bh=6RQUsRlOf1S0OyWLRg9sUacWkafhQFUwDSPqDltTlQ4=;
	h=Date:From:To:CC:Subject:References:In-Reply-To:From;
	b=NvPUonWw/Lm4uw0X6x+ajfKwNV0kn2OaR0xFFL0hHS8CspFlVHLBr4pcrJ87CMyO3
	 NQ5GjjnsSoUU3FplQ1O8MCRg1HW/dTm8Bkm5AL0fpj71tyUvS8O8CEnWrWrX3bf9Ex
	 Weqwq3WvYtrVt8oQXAkr0AV/olsKJhVlqHHN5HJmiw80C5IA2B/iiiCkY0OSayUIeC
	 wOx1AQmYlYehqCEIAHx2E3/WdjuTn54gvmwuIJnU77NCvqUMWIVIiRg8ng9mel+N6G
	 DKc85nD6BlnWWNNHNQ90OqkBGrwZ8oCf1rzRRMMRHI4z4wDRqFcIi6DgbulXMRabXX
	 riOTrulArJIZw==
Received: from gauss4 (10.182.7.102) by EXCH-01.secunet.de (10.32.0.171) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.49; Thu, 17 Dec
 2026 09:16:30 +0100
Received: (nullmailer pid 2879818 invoked by uid 1000);
	Thu, 17 Dec 2026 08:16:29 -0000
Date: Thu, 17 Dec 2026 09:16:29 +0100
From: Steffen Klassert <steffen.klassert@secunet.com>
To: Andrii Tereshchenko <opensource@andrii.net>
CC: Herbert Xu <herbert@gondor.apana.org.au>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn
	<willemb@google.com>, Simon Horman <horms@kernel.org>, Christian Hopps
	<chopps@labn.net>, <netdev@vger.kernel.org>, <ipsec@lists.linux.dev>,
	<stable@vger.kernel.org>
Subject: Re: [PATCH ipsec] xfrm: iptfs: report too-big packets after
 releasing x->lock
Message-ID: <ayOaXW4_OfsdesUh@gauss4>
References: <4eee16d5-40d6-4808-98f4-3e011e7a4c3f@mid.andrii.net>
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
In-Reply-To: <4eee16d5-40d6-4808-98f4-3e011e7a4c3f@mid.andrii.net>
X-ClientProxiedBy: EXCH-04.secunet.de (10.32.0.184) To EXCH-01.secunet.de
 (10.32.0.171)

On Wed, Dec 09, 2026 at 05:04:20AM -0800, Andrii Tereshchenko wrote:
> iptfs_output_collect() drops segments that do not fit a dont-frag SA
> while holding x->lock, and the error it reports can be an ICMP error
> routed back into an IP-TFS SA. When that is the same SA, the CPU spins
> on the lock it holds:
> 
>   watchdog: BUG: soft lockup - CPU#0 stuck for 45s! [swapper/0:0]
>    iptfs_output_collect+0x275/0x5b0
>    __icmp_send+0x59d/0xa90
>    iptfs_output_collect+0x424/0x5b0
> 
> When a hub forwards between two spokes in both directions, two CPUs
> each wait for the other's lock.
> 
> Keep the size check where it is, but move the too-big segments to a
> local list and report them once x->lock is released.
> 
> Fixes: 0e4fbf013fa5 ("xfrm: iptfs: add user packet (tunnel ingress) handling")
> Cc: stable@vger.kernel.org
> Signed-off-by: Andrii Tereshchenko <opensource@andrii.net>

This one does not apply to the ipsec tree, see:

https://patchwork.kernel.org/project/ipsec/patch/4eee16d5-40d6-4808-98f4-3e011e7a4c3f@mid.andrii.net/
