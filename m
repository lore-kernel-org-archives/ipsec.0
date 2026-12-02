Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.96.220.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200492;
	b=na/zCE7NBfWu4iTEKJ8JvdasHVaEQlGZZcrAB5rANByG8xdLIrkoqJ5Sz5f7teXM+pVK
	 9Xr/yfEtYcMlMwRTT5Uxqla64gJkVvXoRuQdL9yJrWd40GoaL6BM3xFT/o6OQ+l+a7jx7
	 SsXCDZad1PBRN44cRaZYmJ8GbkbluhCOb8GAq0AZSUEk0faqMNudZMheS94EQDRnatSWq
	 Iiaqvk968L4diMoFmetq0a0a1kqFFAUr7d3CsBH8QbKV7euU2SDaFG8A89YB/w4scHvaB
	 77VcKJfKMl37dcl9N/ADn2dV2xaqjvl9qpVa8sFj1OgiFl1AmTzSB+zHmf7wSndFRhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200492;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy;
	bh=9M16EQ9kjqAvbOOqKx53r6eo2KB0KusAk2JVZqXLLxM=;
	b=mtRXqKF6zIV1rmah+Dwq9iDpGdLFRRvqGBvAlCpjlkqFcuKeZta08dD2iO5V1be/4xLt
	 StNDAQbRqCCcgnFuCEjFkEQUG19qiKdUXkJmUw5PdXXNky33nTHmCESWyk+agXUvOtlr0
	 pG/6bvgPUfe2eIQDyD0EW9kenz/6lVH53gPHH5RiVg8rBHwPPTfy89mopJ7W+jjPSSTPG
	 mlp2xEKc7GY/qThMDWF57II46mBRPS4qFqdT92oFDQc26JSG5n3jlZwtGPDLxvPexz6la
	 omgUOZ2WE+OwAZWOgT3MuiulNNsWl4Yy43oHQmXKvLMrp7u5OUm4tTTkEkhReaD628g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=secunet.com;
	spf=pass smtp.mailfrom=secunet.com;
	dkim=pass header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b="oe/s9QBe";
	arc=none smtp.remote-ip=62.96.220.36
Received: from mx1.secunet.com (mx1.secunet.com [62.96.220.36])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F0DE606A322
	for <ipsec@lists.linux.dev>; Wed,  2 Dec 2026 08:34:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F0DE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=secunet.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=secunet.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=oe/s9QBe
Received: from localhost (localhost [127.0.0.1])
	by mx1.secunet.com (Postfix) with ESMTP id EA8C920841;
	Wed,  2 Dec 2026 09:34:42 +0100 (CET)
X-Virus-Scanned: by secunet
Received: from mx1.secunet.com ([127.0.0.1])
 by localhost (mx1.secunet.com [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id aL8p1nbfxjhW; Wed,  2 Dec 2026 09:34:42 +0100 (CET)
Received: from EXCH-01.secunet.de (rl1.secunet.de [10.32.0.231])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by mx1.secunet.com (Postfix) with ESMTPS id C43522085F;
	Wed,  2 Dec 2026 09:34:41 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 mx1.secunet.com C43522085F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=secunet.com;
	s=202301; t=1796200481;
	bh=9M16EQ9kjqAvbOOqKx53r6eo2KB0KusAk2JVZqXLLxM=;
	h=Date:From:To:CC:Subject:References:In-Reply-To:From;
	b=oe/s9QBeBmboVyf993KCfz/mZLwoWHo7hGL/5Vy1ehjbqNFYfytgn6BKpnCfcLMCL
	 lB13yK73iiEfISP2jfSZERr+XSudSnc20fQTvS6RGVmx4DF42qcjxpja1SPhyRQlbF
	 nXEbJHCPV0V6/Qw95BZZQK4bnvHtDszmsqxIEq1r92NMoWZIXcLrM3ABWrmJwmlTWa
	 6gfw0wW11aUEdwCm+bjQAfiwjOIQG7NqNKqasLk03nqe4st8e0ksMJcvTI8vFbR1MA
	 wMqODDld+YRqY+zRpR3YlVeXKIjobhPSsQDqETd/IJAjqmL8O7PKrcGmZTdeSFRQWU
	 +ezt6vqKpdFdQ==
Received: from gauss4 (10.182.7.102) by EXCH-01.secunet.de (10.32.0.171) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.49; Wed, 2 Dec
 2026 09:34:41 +0100
Received: (nullmailer pid 2402856 invoked by uid 1000);
	Wed, 02 Dec 2026 08:34:40 -0000
Date: Wed, 2 Dec 2026 09:34:40 +0100
From: Steffen Klassert <steffen.klassert@secunet.com>
To: Eric Biggers <ebiggers@kernel.org>
CC: Hong In-su <his1415@pribit.com>, <herbert@gondor.apana.org.au>,
	<davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <horms@kernel.org>, <sd@queasysnail.net>,
	<andrew+netdev@lunn.ch>, <csh0052@gmail.com>, <oss-drivers@corigine.com>,
	<linux-crypto@vger.kernel.org>, <netdev@vger.kernel.org>,
	<ipsec@lists.linux.dev>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH ipsec-next v4 0/4] xfrm: add ARIA CBC, CTR and GCM support
Message-ID: <aw_YINcm2NPEPSl4@gauss4>
References: <20261201065711.GC7060@sol>
 <20261201090916.52414-1-his1415@pribit.com>
 <20261201171549.GA2023@sol>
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
In-Reply-To: <20261201171549.GA2023@sol>
X-ClientProxiedBy: EXCH-02.secunet.de (10.32.0.172) To EXCH-01.secunet.de
 (10.32.0.171)

On Tue, Dec 01, 2026 at 09:15:49AM -0800, Eric Biggers wrote:
> On Tue, Dec 01, 2026 at 09:09:16AM +0000, Hong In-su wrote:
> > Hi Eric,
> > 
> > I agree that AES has much broader support. I am not claiming
> > any performance or cryptographic advantage of ARIA over AES.
> > 
> > The motivation is to support cryptographic algorithm
> > requirements in VPN products developed for the Korean market.
> > 
> > Similar to Camellia and SM4, which are already supported by
> > XFRM, ARIA is a nationally standardized block cipher with
> > existing implementations in the Linux crypto API.
> > 
> > The benefit is not to replace AES, but to allow users with
> > specific algorithm requirements to use the existing ARIA
> > implementations through XFRM without maintaining local
> > kernel patches for each kernel version.
> > 
> > I believe this is a useful addition for environments where
> > ARIA support is needed.
> 
> Camellia and SM4 are mistakes too and should be phased out too.  Every
> country does not need their own ciphers.
> 
> South Korea (and I have to say South specifically, since North Korea has
> their own ciphers) is also pushing an entirely different block cipher,
> LEA.  And SEED is already in the kernel too.  So that's three block
> ciphers for just one country, so they do not even agree on one.
> 
> At this point I think we should just say no.  There is a huge
> maintenance cost to supporting all of these in the crypto layer.
> (And as Antony pointed out this has no codepoint allocated in IKEv2.)

Right, and without IKEv2 codepoints this is pretty useless. I don't
apply this without the needed codepoints.
