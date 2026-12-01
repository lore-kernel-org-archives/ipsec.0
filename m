Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.96.220.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796106854;
	b=SZZxzUHFMW3Q9wOl4tBLQJYMZE8mY1/W/7dRMN03d79Ur5m6ouj7ji7iTc5jt6zF+RmX
	 +wv5FDH8ayStznKF81hxHjB2cylB+jNxG5yRWoJqY74TvzZtkf9JJDL0DLbgwTyNNwQKy
	 GfzWLCgHaMl60xlQJgOWcbVX+9U4J/zf7dWF/Xs825OlTJYeXKA0Pw9HPbEixIsCFo34T
	 pX/AXl4VM9HZ+zR6DaT4GBDG037lw1API5t26f/ZWU2GWOE51d8qBss5LyA3VjsbI5apE
	 6VfpfnrFuLE4J103SBlgLZhXt3a3eLRKqTW/gB9mlNfO1AvTuZiy3I6mc7QW/EK/dXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796106854;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy;
	bh=pyomz7cvIis/0SRS9dz/f13GNBmgxNCQ7sqOUFUNT0Q=;
	b=fnEQKL/xwwBz2tC1Kk+i7mMijmstWAst6Dy13jUe6pgA59PW9HoYw3pLY/8afo0ocMlq
	 9g3TaMo30YjhkLGsAlUe3pETHi1b2eu5zjqXOHDnpm3FO4zoM91u3JZoAVII6F3+Dg4Eg
	 DOHA7zusSVbjUa6LgKzRLy6esdeXlnY2me0AbblvGbTwE0Ol5Tfm5340+W6vdAshbyu4U
	 mXKSPG7RLwwT01HJcIML4zyQEdx57BdXC7X0VGq6DCJ9yjc9+d3kaL/CfA80i76BL8CSu
	 CQNEVD6sBBOhpbLALVEoMCuV924Qp+QpBNGH3vGZsrYr/UQNtg9FUMzTBwjhdJcoa1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=secunet.com;
	spf=pass smtp.mailfrom=secunet.com;
	dkim=pass header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=H10IGVgl;
	arc=none smtp.remote-ip=62.96.220.36
Received: from mx1.secunet.com (mx1.secunet.com [62.96.220.36])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A13FC606A32C
	for <ipsec@lists.linux.dev>; Tue,  1 Dec 2026 06:34:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A13FC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=secunet.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=secunet.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=H10IGVgl
Received: from localhost (localhost [127.0.0.1])
	by mx1.secunet.com (Postfix) with ESMTP id 6F492207FC;
	Tue,  1 Dec 2026 07:34:04 +0100 (CET)
X-Virus-Scanned: by secunet
Received: from mx1.secunet.com ([127.0.0.1])
 by localhost (mx1.secunet.com [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id qqKPWc0TAs9X; Tue,  1 Dec 2026 07:34:03 +0100 (CET)
Received: from EXCH-01.secunet.de (rl1.secunet.de [10.32.0.231])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by mx1.secunet.com (Postfix) with ESMTPS id 79F7920853;
	Tue,  1 Dec 2026 07:34:03 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 mx1.secunet.com 79F7920853
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=secunet.com;
	s=202301; t=1796106843;
	bh=pyomz7cvIis/0SRS9dz/f13GNBmgxNCQ7sqOUFUNT0Q=;
	h=Date:From:To:CC:Subject:References:In-Reply-To:From;
	b=H10IGVglwfsUJHONAb0qES4TZbB34TN1zDhTbwXWJHQh7RKskKavzIBdociAosUyj
	 vP+PnM43BIuEOW3RUXTdev+6mGoqwYg7TT3tsMxAiHeUK9MwYhJavcQJ+U/RrfU9Ak
	 jh5sDXpiOjDhx13C0PCGMSAD11Z7TXqj7BOFlGKOhIr4729lMi9lcp3HSOOyrsodHR
	 cencM/WmjAhR6iX7cJONiE+UnCBzpLbnmYzALZew2Wyyi3hd5nN8x5y3FlPcAkKpoi
	 bu9EKzSJJRFVxbtCjIUIsE3wvgd4xEpbWZ5jgLQVhAAukkugQXzhLzPSECHagmWfra
	 LDHj8czc2drcQ==
Received: from gauss4 (10.182.7.102) by EXCH-01.secunet.de (10.32.0.171) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.49; Tue, 1 Dec
 2026 07:34:03 +0100
Received: (nullmailer pid 778590 invoked by uid 1000);
	Tue, 01 Dec 2026 06:34:02 -0000
Date: Tue, 1 Dec 2026 07:34:02 +0100
From: Steffen Klassert <steffen.klassert@secunet.com>
To: Jianbo Liu <jianbol@nvidia.com>
CC: <netdev@vger.kernel.org>, <ipsec@lists.linux.dev>, Herbert Xu
	<herbert@gondor.apana.org.au>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Simon Horman <horms@kernel.org>, Florian Westphal
	<fw@strlen.de>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH ipsec 0/4] xfrm: Fix device state teardown races
Message-ID: <aw5qWhJOBLIZvq1F@gauss4>
References: <20261125013412.1123866-1-jianbol@nvidia.com>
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
In-Reply-To: <20261125013412.1123866-1-jianbol@nvidia.com>
X-ClientProxiedBy: EXCH-02.secunet.de (10.32.0.172) To EXCH-01.secunet.de
 (10.32.0.171)

On Wed, Nov 25, 2026 at 03:34:08AM +0200, Jianbo Liu wrote:
> Three fixes for the teardown of xfrm device offload state and one
> revert, for ipsec.
> 
> xfrm_dev_state_free() runs for the same state from the state GC, from
> the device flush and from xfrm_state_find(). Commit 89fefad9f971
> ("xfrm: serialize state GC with device state flush") serializes the
> first two with a mutex, but xfrm_state_find() runs under RCU and
> still races with the flush.
> 
> Let only one caller free the device state of an SA, hold a state
> reference in the flush and wait for an RCU grace period before the
> free. The mutex is not needed after that, so revert that commit.
> 
> 1. xfrm: Give GC list nodes their own storage
>    Stop sharing the GC list nodes with the bydst and bysrc hash nodes.
>    Patch 2 uses gclist on states that RCU readers may still walk.
> 
> 2. xfrm: Serialize device state teardown
>    Let only one caller free the device state of an SA.
> 
> 3. xfrm: Wait for an RCU grace period before freeing device state
>    Let RCU readers of the driver state finish before the free.
> 
> 4. Revert "xfrm: serialize state GC with device state flush"
>    Remove the mutex that the fixes above make redundant.
> 
> Jianbo Liu (4):
>   xfrm: Give GC list nodes their own storage
>   xfrm: Serialize device state teardown
>   xfrm: Wait for an RCU grace period before freeing device state
>   Revert "xfrm: serialize state GC with device state flush"
> 
>  include/net/xfrm.h     | 10 +++----
>  net/xfrm/xfrm_device.c |  4 +--
>  net/xfrm/xfrm_state.c  | 61 ++++++++++++++++++++++++++----------------
>  3 files changed, 44 insertions(+), 31 deletions(-)

Series applied, thanks a lot Jianbo!
