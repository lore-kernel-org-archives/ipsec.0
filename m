Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.96.220.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796970411;
	b=D+6zAlIZmJJ2ZBFuTOSxAzRlfCvS/SWGUDNjgxb73i+ypqRvSqPlZCzkLtRIm+DWwqgl
	 ZWfKJBjGLdlg0+7BBmtn0t1dAAa5jcfEFyJWVO9rU7UbXMdnVTlLAAuY/m0ugmA0yujlY
	 2mhO1eytY0sG7BXjjrO+bKylG6A0m5JLME6WFa4ZJIpnrjP3qH0B6pD4dYntldmDK1bAx
	 E37/UYuxtSPv8OXc6tjKLGFwLTb9cutOQR+xZwTw0Xzssn43Gu00ppIVtyYAbltChnR90
	 AFlg+XXJkisN/AYZ59LUm+lc51U7MN9A9oBmctFoXV2E3uatqkCh7AlHKt3bJkb/XRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796970411;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy;
	bh=x+sa/YNXTD9zhRNivnaAMcolkkWnozhj6QLHCZ8nVIY=;
	b=YFNfXVWwPLDdHJ380dysazV7pFXxsOPVozU3+dHZzFNXk/kMyj/Ge3aDX/UB3ewNeYtO
	 WwU+X+MD46BBnsFeA9eCfRF3VQXPyJ8ydzbXDOGpcgODi2LfJQSXbF8H05vwN6KbHPIEC
	 AZ4RDbmV1jv82ub1SsNu8BCXE2J67GiqFIRpjv/YesyYD+ENcS/x2Mq4iPrQXPvVRYVGa
	 8uoU8Zi75ieNBh/Zwap7TR88kBcYTqdhLjn9V/CA/tQxV9ZwUSRvAw7Nl3wNo+D92cELR
	 xLJG7wwkbfu3JY7YbJlB9o067hNEZ3iUAuAhilYMcjiQzwlshc3yM07k6jdB+CKj5fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=secunet.com;
	spf=pass smtp.mailfrom=secunet.com;
	dkim=pass header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=f0F2sAFr;
	arc=none smtp.remote-ip=62.96.220.36
Received: from mx1.secunet.com (mx1.secunet.com [62.96.220.36])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EA34606A684
	for <ipsec@lists.linux.dev>; Fri, 11 Dec 2026 06:26:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EA34606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=secunet.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=secunet.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=secunet.com header.i=@secunet.com header.a=rsa-sha256 header.s=202301 header.b=f0F2sAFr
Received: from localhost (localhost [127.0.0.1])
	by mx1.secunet.com (Postfix) with ESMTP id BEDAD2067A;
	Fri, 11 Dec 2026 07:26:43 +0100 (CET)
X-Virus-Scanned: by secunet
Received: from mx1.secunet.com ([127.0.0.1])
 by localhost (mx1.secunet.com [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id ppLkBpdwNU96; Fri, 11 Dec 2026 07:26:43 +0100 (CET)
Received: from EXCH-01.secunet.de (rl1.secunet.de [10.32.0.231])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by mx1.secunet.com (Postfix) with ESMTPS id 1B1D7201C7;
	Fri, 11 Dec 2026 07:26:43 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 mx1.secunet.com 1B1D7201C7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=secunet.com;
	s=202301; t=1796970403;
	bh=x+sa/YNXTD9zhRNivnaAMcolkkWnozhj6QLHCZ8nVIY=;
	h=Date:From:To:CC:Subject:References:In-Reply-To:From;
	b=f0F2sAFrMK+I/PDtNINAGPm4bnDp7iU+Py86hJxPd7zRWka4alpya3YrlMoDpkDvq
	 08BS+431R095xsVdbqnvw/Q+kKGfo8pMIyqShr+aUj94HebIyrGyfqOeCIsnwXUMEw
	 tNf6HQ0h6iM74lfsiTVjqSlMXQYWkuZI/VXtaB1Nu6c7IF1EAQjkQ/MvhDmBuJgVjj
	 EN91t2p0M6Nt6YUwLuryU8qWVajmYAGbhRdWXhekJqcjg/xRL2YV9TGuHB0d2CjXGt
	 s65cFAcWzcQXOv+bUaumAJtQxvN5HcV/Jf+sb6b4eDvccNd3yucqQoYmw/4K/E46Bb
	 LoY2RYygecG9w==
Received: from gauss4 (10.182.7.102) by EXCH-01.secunet.de (10.32.0.171) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.49; Fri, 11 Dec
 2026 07:26:42 +0100
Received: (nullmailer pid 463269 invoked by uid 1000);
	Fri, 11 Dec 2026 06:26:41 -0000
Date: Fri, 11 Dec 2026 07:26:41 +0100
From: Steffen Klassert <steffen.klassert@secunet.com>
To: Yasuaki Torimaru <yasuakitorimaru@gmail.com>
CC: <herbert@gondor.apana.org.au>, <davem@davemloft.net>,
	<edumazet@kernel.org>, <kuba@kernel.org>, <pabeni@redhat.com>,
	<horms@kernel.org>, <netdev@vger.kernel.org>, <ipsec@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: Re: [PATCH ipsec] xfrm: account each XFRMA_MIGRATE attribute in
 xfrm_migrate_msgsize()
Message-ID: <axuXoQoHoF2H0xC8@gauss4>
References: <20261130163321.2863669-1-yasuakitorimaru@gmail.com>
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
In-Reply-To: <20261130163321.2863669-1-yasuakitorimaru@gmail.com>
X-ClientProxiedBy: EXCH-04.secunet.de (10.32.0.184) To EXCH-01.secunet.de
 (10.32.0.171)

On Tue, Dec 01, 2026 at 01:33:21AM +0900, Yasuaki Torimaru wrote:
> xfrm_migrate_msgsize() sizes the migrate entries as a single
> XFRMA_MIGRATE attribute holding num_migrate structures, but
> build_migrate() emits one XFRMA_MIGRATE attribute per entry through
> copy_to_user_migrate().  The estimate is short by one attribute header
> for every entry after the first: 4 * (num_migrate - 1) bytes, up to 20
> bytes for XFRM_MAX_DEPTH entries.
> 
> The slack in the skb head usually hides this.  When the skb gets less
> than 4 * (num_migrate - 1) bytes of tailroom beyond the requested size,
> the last nla_put() in build_migrate() fails with -EMSGSIZE and
> xfrm_send_migrate() hits BUG_ON(err < 0).
> 
> On v7.4-rc4 with x86_64_defconfig plus CONFIG_XFRM_MIGRATE=y (and
> CONFIG_XFRM_SUB_POLICY not set), an XFRM_MSG_MIGRATE request with three
> entries, XFRMA_KMADDRESS and XFRMA_ENCAP asks for 384 bytes, gets 384
> bytes of tailroom and writes 392:
> 
>   kernel BUG at net/xfrm/xfrm_user.c:3670!
>   Oops: invalid opcode: 0000 [#1] SMP PTI
>   CPU: 0 UID: 1000 PID: 71 Comm: migrate_poc Not tainted 7.4.0-rc4 #4 PREEMPT(lazy)
>   RIP: 0010:xfrm_send_migrate+0x382/0x3b0
>   Call Trace:
>    <TASK>
>    km_migrate+0x90/0xe0
>    xfrm_migrate+0x472/0x790
>    xfrm_do_migrate+0x29b/0x380
>    xfrm_user_rcv_msg+0x19d/0x3d0
>    netlink_rcv_skb+0x57/0x110
>    xfrm_netlink_rcv+0x2c/0x40
>    netlink_unicast+0x278/0x3a0
>    netlink_sendmsg+0x21d/0x460
> 
> The request needs CAP_NET_ADMIN over the network namespace only; the
> trace above is from uid 1000 after unshare(CLONE_NEWUSER | CLONE_NEWNET).
> The caller first adds a policy with one transport mode ESP template; no
> state is required.  SADB_X_MIGRATE on PF_KEY ends up in the same
> xfrm_send_migrate() through km_migrate(), without an encap template.
> 
> Whether the BUG_ON() is reached depends on the tailroom that
> nlmsg_new() actually gets, which follows the cache line size,
> NET_SKB_PAD, sizeof(struct skb_shared_info) and MAX_HEADER
> (CONFIG_WLAN, CONFIG_MAC80211_MESH, CONFIG_HYPERV_NET=y and the IP
> tunnel options), and on CONFIG_XFRM_SUB_POLICY, which adds
> XFRMA_POLICY_TYPE.  On x86_64 the BUG triggers with three entries,
> XFRMA_KMADDRESS and XFRMA_ENCAP when MAX_HEADER is 144 and
> CONFIG_XFRM_SUB_POLICY is not set, and with two entries,
> XFRMA_KMADDRESS and XFRMA_ENCAP when MAX_HEADER is 80 and
> CONFIG_XFRM_SUB_POLICY=y; the x86_64 distribution kernels tried do not
> hit it.  The unmodified distribution kernels Fedora 45
> 7.3.6-300.fc45.ppc64le, Fedora 45 7.3.6-300.fc45.s390x and AlmaLinux 9
> 5.14.0-741.27.1.el9_9.ppc64le hit it from an unprivileged user
> namespace, with five entries and XFRMA_ENCAP (Fedora ppc64le, s390x)
> or six entries, XFRMA_KMADDRESS and XFRMA_ENCAP (Fedora and AlmaLinux
> ppc64le).  AlmaLinux 9 sets CONFIG_PANIC_ON_OOPS=y and panics.
> 
> Count each entry as its own attribute.
> 
> This was found by an AI code review agent (Claude Code,
> claude-mythos-5-2) while reviewing the BUG_ON(err < 0) sites in
> xfrm_user.c.  It was not hit on a production
> system, and there is no syzbot report.  It was confirmed in QEMU with a
> userspace reproducer that adds the policy and sends XFRM_MSG_MIGRATE;
> reproducing it needs no kernel modification or error injection.  With
> the fix applied on x86_64, all 24 combinations of 1..6 entries with and
> without XFRMA_KMADDRESS and XFRMA_ENCAP succeed with and without
> CONFIG_XFRM_SUB_POLICY.
> 
> Fixes: 5c79de6e79cd ("[XFRM]: User interface for handling XFRM_MSG_MIGRATE")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yasuaki Torimaru <yasuakitorimaru@gmail.com>

Applied, thanks a lot!
