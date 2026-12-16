Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.96.220.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409313;
	b=ehCLNkYnYxggKw3kz66tpOTDP4Cu4mOaNCJ8AC6pSHmdQEuRDeo/k62P2s9AGmZR2ZMj
	 ysaAcZQMfsYZVUo3ukQycw8R7P8NKTSlKvmPm7/yHW3NrCYCWkhgM65gpXTxhnbDYdJ6Q
	 I/2ilDp+enNE6u2vXq4fCvq+LGJxOWtqevHiDjhaneWHQCm7dZ9o9aIwzdnHNw0Fwz8lL
	 V41eD7vhcUsOS8KEtUQGPusBiwJdMYZgS9op0KO3d54yYgqZT4q5hysWfevDnY0h2b8im
	 T5F2m02cGwa0Xzo8KynaEMGDOjfCYnra9zug3pSGEvNL1kiZnFZY74vY0guVyISSNJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409313;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy;
	bh=dHWDFEC4AYAsEeovqhd6pWXtVRlyxEWrb5R+YKVRevs=;
	b=rop/YgZZjccUn4I3SnyLQ7uKhGMtJe2RWBzM6eXkkPoSzLTFUTt515NDmEdmBQBfr5uh
	 1rmbLM+OEKdXf2Z+AoOWLzyjuN3iks0MQTYx9OD1QvuRSQ62z5WenyuUF+5iqdFApGgTU
	 ALpk9kGYLiQp9/210vBBOtg8oO+tl+iGxU5KCegHVuFQckHKwoPGumC4GHBj8A8yNjPqB
	 oTxjWuLhkauZaDZP8k6TPbz6H7bHjTkCqL/a1ijIIakSzuE9JUkODqGjZ+qSdZtpJCeCB
	 Lerjj5CIvroFtZfOR4rAsceokzwejYTbg3anVklupKe97BeEDYLISa3GJustmZLo1GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=secunet.com;
	spf=pass smtp.mailfrom=secunet.com;
	dkim=pass header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=qOUl4j0A;
	arc=none smtp.remote-ip=62.96.220.36
Received: from mx1.secunet.com (mx1.secunet.com [62.96.220.36])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0116B606A320
	for <ipsec@lists.linux.dev>; Wed, 16 Dec 2026 08:21:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0116B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=secunet.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=secunet.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=qOUl4j0A
Received: from localhost (localhost [127.0.0.1])
	by mx1.secunet.com (Postfix) with ESMTP id A6E6D20842;
	Wed, 16 Dec 2026 09:21:44 +0100 (CET)
X-Virus-Scanned: by secunet
Received: from mx1.secunet.com ([127.0.0.1])
 by localhost (mx1.secunet.com [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id RyYUXW6IocOt; Wed, 16 Dec 2026 09:21:44 +0100 (CET)
Received: from EXCH-01.secunet.de (rl1.secunet.de [10.32.0.231])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by mx1.secunet.com (Postfix) with ESMTPS id 2529E201A7;
	Wed, 16 Dec 2026 09:21:44 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 mx1.secunet.com 2529E201A7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=secunet.com;
	s=202301; t=1797409304;
	bh=dHWDFEC4AYAsEeovqhd6pWXtVRlyxEWrb5R+YKVRevs=;
	h=From:To:CC:Subject:Date:From;
	b=qOUl4j0AN19QnGD/NUXV309vXxGIJ5kLrcXTSn+oRvKJdiIVDUNpQA3wXnenH6yzl
	 Uy3edbk8tJb9VJ/6oqZLt0lzMv+jDW6OxinTHYhnvWegSh3cosF5thkRUMHIm3rq6r
	 AQSwMo0Zy4xCe7E5C5WSQ1Y8wD4CxePvMDgb6EHVyoHTHx5JmGaba9ZYyO8MqKr9+9
	 gvM53xjX168hxBeh4BU2b8K+8uaBK3cGIjSIQqqNCvdmf/dGx4CnQbmFJIfwLhm8Qp
	 UcvqCojLJnyM6QefO66HKp1NEZXEivP5Hsd9eSsVI4iTe+03ESDk5ih9BvlfAlkh6w
	 g0AvfOAVYF7PQ==
Received: from gauss4 (10.182.7.102) by EXCH-01.secunet.de (10.32.0.171) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.49; Wed, 16 Dec
 2026 09:21:43 +0100
Received: (nullmailer pid 3558297 invoked by uid 1000);
	Wed, 16 Dec 2026 08:21:42 -0000
From: Steffen Klassert <steffen.klassert@secunet.com>
To: David Miller <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
CC: Herbert Xu <herbert@gondor.apana.org.au>, Steffen Klassert
	<steffen.klassert@secunet.com>, <netdev@vger.kernel.org>,
	<ipsec@lists.linux.dev>
Subject: pull request (net-next): ipsec-next 2026-12-16
Date: Wed, 16 Dec 2026 09:21:22 +0100
Message-ID: <20261216082134.3557581-1-steffen.klassert@secunet.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: ipsec@lists.linux.dev
List-Id: <ipsec.lists.linux.dev>
List-Post: <mailto:ipsec@lists.linux.dev>
List-Help: <mailto:ipsec+help@lists.linux.dev>
List-Subscribe: <mailto:ipsec+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ipsec+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ipsec+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EXCH-04.secunet.de (10.32.0.184) To EXCH-01.secunet.de
 (10.32.0.171)

1) docs: xfrm: Fix the two aevent sysctl paths
   Fix the sysctl names in the async event documentation, so the
   documented paths match the ones the kernel registers.
   From Karl Mehltretter.

2) xfrm: check state validity under lock in xfrm_state_find()
   Move the state validity check under the lock in the state lookup,
   so an invalid state can't slip into the output cache.
   From Tristan Madani.

3) xfrm: remove three registration spinlocks
   Drop the dedicated registration spinlocks, as the objects they
   guard are already RCU protected and only change rarely.
   From Eric Dumazet.


Please pull or let me know if there are problems.

Thanks!

The following changes since commit 66726ba54a01a2951688a56f5eb4d13d063acbea:

  Merge branch 'net-hinic3-bugfix-for-later-patch-set' (2026-11-18 18:09:28 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/klassert/ipsec-next.git tags/ipsec-next-2026-12-16

for you to fetch changes up to 4d12fa4df5c15cebc587644e84b8f972874e66f1:

  xfrm: remove three registration spinlocks (2026-11-24 08:09:38 +0100)

----------------------------------------------------------------
ipsec-next-2026-12-16

----------------------------------------------------------------
Eric Dumazet (1):
      xfrm: remove three registration spinlocks

Karl Mehltretter (1):
      docs: xfrm: Fix the two aevent sysctl paths

Tristan Madani (1):
      xfrm: check state validity under lock in xfrm_state_find()

 Documentation/networking/xfrm/xfrm_sync.rst |  4 +-
 net/xfrm/xfrm_state.c                       | 65 ++++++++++-------------------
 2 files changed, 24 insertions(+), 45 deletions(-)
