Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.96.220.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981605;
	b=eFqWHxfDxR2OvQSCKFgaYDgqFt10NHHeeucpODKoQIIY0KIq+gh15ioe67Dtz4/8VQhq
	 bQnmR46jyk4JzhRAkE33oxq7fG61Kzl1wEk+t1UWZmhcpnbuyxCI3DTui5IzEjLYXIJ8S
	 KOPvuo1ibVpkqtVzy1C8tD/4iiW0RpBF4REljH8NLPN2OS+9PaamGLxf3iPRCrjK0Krz8
	 pXfZhCyfy+SpMYvyelowIwjbuybi1QzMHCzd/RzYnrQ+Ez0/4BYGM7BPLj230m4w9Zu5m
	 TeSjtjeoycZzbBxrfDqmFkvIlDrhoLSJ/n7XXJVmekB0BCMyfoCFyJX1EJPO44P4zzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981605;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy;
	bh=CZsuIr8sbIHG7wgHyw24iKrqHa7JYz46O9JDS2ITGik=;
	b=XTzZ4s56iBGbbArMc3VFRLKT1R3Cf7mFHl9nH5fEG4QyOwzMIiIBN1CBK/CTXH+c1rvR
	 94iBeuDnQdGm64ZYt7QqHQ5fLHMiAac7dfhabUlhvZ0a+vuX03fakmtdKxscodt0G6i1N
	 hKdoXytrYaINQMNGHnH0WDAGwwCA+bOu06yN/8137BKDNmqhuKnABCX7ajo4HcMcwfJqT
	 xvAULU2ZzKFky4yWSbqnAWLU0dYjkX66V8fb+d2YsDpZP7Zst64Vd28HgGtLB6Rl30oMm
	 CtxbZv793E7om1QUWLy6xBAxcrUDoW8xpvsVcB+y0HE7THUefKhBRiK9tcl9EkeJK4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=secunet.com;
	spf=pass smtp.mailfrom=secunet.com;
	dkim=pass header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=wWOn0do4;
	arc=none smtp.remote-ip=62.96.220.36
Received: from mx1.secunet.com (mx1.secunet.com [62.96.220.36])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E91F606A31D
	for <ipsec@lists.linux.dev>; Fri, 11 Dec 2026 09:33:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E91F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=secunet.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=secunet.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=wWOn0do4
Received: from localhost (localhost [127.0.0.1])
	by mx1.secunet.com (Postfix) with ESMTP id 3D0252082E;
	Fri, 11 Dec 2026 10:33:23 +0100 (CET)
X-Virus-Scanned: by secunet
Received: from mx1.secunet.com ([127.0.0.1])
 by localhost (mx1.secunet.com [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id y8WQ_JE5dUfy; Fri, 11 Dec 2026 10:33:22 +0100 (CET)
Received: from EXCH-01.secunet.de (rl1.secunet.de [10.32.0.231])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by mx1.secunet.com (Postfix) with ESMTPS id 6480C20799;
	Fri, 11 Dec 2026 10:33:22 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 mx1.secunet.com 6480C20799
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=secunet.com;
	s=202301; t=1796981602;
	bh=CZsuIr8sbIHG7wgHyw24iKrqHa7JYz46O9JDS2ITGik=;
	h=Date:From:To:CC:Subject:References:In-Reply-To:From;
	b=wWOn0do4/2RqW4e+6/A8kErg+3MjUJZycPLT6FTkAe/ZTETeGFvAgGlSUj+i+S6VR
	 TlzHL5BQBINE96rZnUz/uJdqxLHCTrg33dRWemj8hX4bJXbK05hClB0mq8pPwGVnii
	 qUY7lJM82tbN3i6otEwWoUw1CKwDFUnWiCYE6eXfvJu7bGe7Lp80GRbGIcjrtdvLKv
	 oV4BG5WT5qVogyZpnT8FoL9b6xisczpU3q/8cJDAK5URvBlvG4ai0LmObLhDT+yMM5
	 jzekS0iasrE8wPe/xmgY7y1veDhnQaaG89BTs6bS+jkNou7KMAcgPylCqffiwduw+x
	 1DcnUSXJ3on7w==
Received: from gauss4 (10.182.7.102) by EXCH-01.secunet.de (10.32.0.171) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.49; Fri, 11 Dec
 2026 10:33:21 +0100
Received: (nullmailer pid 919869 invoked by uid 1000);
	Fri, 11 Dec 2026 09:33:20 -0000
Date: Fri, 11 Dec 2026 10:33:20 +0100
From: Steffen Klassert <steffen.klassert@secunet.com>
To: <patchwork-bot+ipsec@kernel.org>
CC: Andrii Tereshchenko <opensource@andrii.net>,
	<herbert@gondor.apana.org.au>, <davem@davemloft.net>, <edumazet@kernel.org>,
	<kuba@kernel.org>, <pabeni@redhat.com>, <willemdebruijn.kernel@gmail.com>,
	<horms@kernel.org>, <chopps@labn.net>, <netdev@vger.kernel.org>,
	<ipsec@lists.linux.dev>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH ipsec 0/2] xfrm: iptfs: charge shared fragments to the
 inner packet's truesize
Message-ID: <axvDYHqjEyaYyswD@gauss4>
References: <11df3eb5-b410-41bb-9198-b6c64654d029@mid.andrii.net>
 <179698140358.24203.9107844784801225244.git-patchwork-notify@kernel.org>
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
In-Reply-To: <179698140358.24203.9107844784801225244.git-patchwork-notify@kernel.org>
X-ClientProxiedBy: EXCH-04.secunet.de (10.32.0.184) To EXCH-01.secunet.de
 (10.32.0.171)

On Fri, Dec 11, 2026 at 09:30:03AM +0000, patchwork-bot+ipsec@kernel.org wrote:
> Hello:
> 
> This series was applied to klassert/ipsec.git (master)
> by Steffen Klassert <steffen.klassert@secunet.com>:
> 
> On Sat, 28 Nov 2026 19:00:42 -0700 you wrote:
> > 1/2 makes the inner packets that share the outer packet's page fragments
> > pay for them in truesize. Without it, any sender whose large packets
> > cross the tunnel can trip a WARN in skb_try_coalesce() on the receiver,
> > and receive queues hold more than they are charged for. 2/2 adds a
> > selftest.
> > 
> > Andrii Tereshchenko (2):
> >   xfrm: iptfs: charge shared fragments to the inner packet's truesize
> >   selftests: net: test the truesize of IP-TFS inner packets
> > 
> > [...]
> 
> Here is the summary with links:
>   - [1/2] xfrm: iptfs: charge shared fragments to the inner packet's truesize
>     https://git.kernel.org/klassert/ipsec/c/bc8667776337
>   - [2/2] selftests: net: test the truesize of IP-TFS inner packets
>     (no matching commit)

The bot was not quite right here, I just applied 1/2.
