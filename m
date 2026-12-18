Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577044;
	b=csXdJiIDY1wvyiq8xEUy8g6O6kMo7wVSYyvyJys8/dFKCK0u2ir4bCxkj6w7XNS8+jC1
	 NNjsS61s6bPvv+AtoE3oZRCqVmrJPeg3DbsA2nNkh6NhJqxr5GpN2omqyw/ldHsvoqlY5
	 Cu3tiI7014UYzt9iHkgFH7GNzW4EM49EOtjqXaCkU9evCrMVPzd5MWJAgjfBc523zT3Aj
	 7jVT4fDLdem4vHoutcFdyjLqCNHAIB3rNSIZYq3DoW8BcQ2B76H2xuZnRhwJFlB0UmqoH
	 ghUsn/WdGxw3Ax8c7wfxZOjR7tvqV9s9V0aMo+VkYAR9RJz3GMrm92F4R0hTt39qUJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577044;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FZ+wOVWTnb9HuDbA1krG94mV5FUC+7gDa1v6+UEHwB0=;
	b=fzPnye9bSI5PozbTPfxbqDJqcUATMMyr0kLsZVq3FQbhAv8C+ewK6QazTag5wZCJC8Tj
	 nQXESB9HZIDM8xUBVjGM1yzBSv/WaIkz4urh9Oi4zN4QSMHFIpfJkckNiTEPNkxTFba4n
	 nuZVDdz9WybYBBCzkhMQ1NVnDxbsqmwal+ASJtau5qo13U9gfqUgBQhhg9HypRwny/dmy
	 XznKgv1GHSfMtrL2HYBjjVdcQNB19nWwODRLMwRAngFk5FId+yfUo+p8OMAiVX4Qyh1YM
	 BifpX3lPO5xO5QhTNqGT33B35SeodFs7qz3jx95QZ0ddsw6O3k0GfVr6OMpBDGk4/CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b="algRQ/yp";
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AB36606A689
	for <ipsec@lists.linux.dev>; Fri, 18 Dec 2026 06:57:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AB36606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=algRQ/yp
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1a3c08d6928so2464573c88.0
        for <ipsec@lists.linux.dev>; Thu, 17 Dec 2026 22:57:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1797577040; x=1798181840; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FZ+wOVWTnb9HuDbA1krG94mV5FUC+7gDa1v6+UEHwB0=;
        b=algRQ/ypUH3Xciqv2OKlVPStQ6Dvf/kRH4HFo2eNl34Ui3ApgX/PAZKg6X2MbROeTJ
         ffiX/W2PXWV4XJdanxOMWQdfnT2hGiHG6iV40tPlO/paeNdPuFAZinHwyCnBtkJCID0G
         Bxu6tkmqXhQHmRWsPvhhoCSg7465hvfQrk/hUvE80W7Mm7Rfur3lIiOY3hwb0JvRo+dt
         7KJdNdojXL53vVSKsrEycV+gBggSkfCHcoJYYbGb+aRtnLYrGsAlZxIYyJqGOlGCtog1
         lVDTUSJzmLZMtdlf5Zksr2ob9lShU2b7ZjT1Yu8Gm2pUGw8xtSNgZkAwP0fvu6uGp8eb
         +9jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797577040; x=1798181840;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FZ+wOVWTnb9HuDbA1krG94mV5FUC+7gDa1v6+UEHwB0=;
        b=yeWhD5szlyuD8LUx2khSVXXhRKjQiw3o8C61mHQIxZ/5EtL+Cjbd8ydsB1OaEWpdQU
         j6jBo0K0i0y+sutpzAilBFGqS/YtVS73DFHyFHdVWd6okPN+saTOJ9UfQb+OJD09ZyM3
         UWGqlU/GnDI0pZApxeo68nyqCwIQ5VxoT2WQexR2uNu4ntxW/nS+bpW9dy6jFBef3JbU
         vuf1yZ/9083oXO9SDAanaeqAWn25YlLNfumP/53tW3VBr2Kr6iMebhIW6L7N50KS4JYt
         0WuzX/TCpv5RNlxdQcoTLJfphOjUMtO6uIjeXe2cXNz61o2smQdBiuqLnCo99lh7dB8a
         P/GA==
X-Forwarded-Encrypted: i=1; AL+hErH0LIEYQXCmX/D8r/Ss4w6Vl3VyHBj0cEU//06wx1u/oRsHL0UrWBsFEyTn+mvqPVSo5H1Cfw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFwJdBn7NA6zM9Dyb5DPtVHxKpbIPNGmCRwKB0zsd+PGIJVfM9L
	gaDtCAAT0PHE2K6l6IdA5RgNqkwFz5E+1qFDtq6s88r/rMbMhRUTwHlI3C7jNP1H5Q==
X-Gm-Gg: AZFdTZd8rH7y990J6oUHAgrn0uWecr5SWIDrHmPnR9i4N1gjYrwNZBw6tv6GxeCK+pk
	zvfoFoMkJjweLjDlfKI9nSvCgWevE9r3Jj931meb92iB0uNT5It426IClZuDJIrL71C/WpMmnJX
	hGLGrAaxdCMqL5IaMg+Des0hNChd8OPnHsmGsseuiHDz7hWV2iVxF/++kTzR2nRVZlHwA13ZkDF
	t8LADyHWrGFrVK/eJPxRmSbtjwGWp3p7kReH47HX0YwaBDDgwjSojr2E0TWhRvxt8xCj41JSIj/
	SWoZ0BVHNIvsLt2+wVjGNYCb2/a6zG+6INni9ixYs2+BUYzT0fGjGB6QOI2AJUWrHv12teGmD+Q
	DjnI8KzpIZqyU9bxxZtu/kD/UD7gi3qasrCEUzkwJnrMpkE4MzqILvy/zRwyNTCtocI272qaKPq
	eE+1gu3xQLWH0K8FCNE1Y6VN+tBKWGybZlt93l3b1a9Yo3skC2AUQD4KzyJuw/chIqK22Npxmwd
	peU/g+Dh/Y06pNkP6vWHxQeo0u+tKs1/sR+f+1QzmUz4RGgMH1/EcAGQ9uj6ZUctQmYHVI3ibRR
	ZgAdq1pEnzLBQh320yjPCE2P2kZCkPoh8sKwUEFFX5Wd6PZ0qx45xMQru8HK+0IhbhC6/86ixdP
	5H7U6T8uBQ9fqV6ZrBWJoWQo3iL6Jmn6m
X-Received: by 2002:a05:701a:cc0f:10b0:1b8:fd6c:9cf1 with SMTP id a92af1059eb24-1be985ba153mr1063264c88.6.1797577040457;
        Thu, 17 Dec 2026 22:57:20 -0800 (PST)
Received: from p1.. (129-219-8-28.nat.asu.edu. [129.219.8.28])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78418aec6sm24220548c88.4.2026.12.17.22.57.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:57:20 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	co+ea8c0b8f07b41260@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	stable@vger.kernel.org
Subject: [PATCH net] xfrm: interface: cap the headroom inherited from the lower device
Date: Thu, 17 Dec 2026 23:57:11 -0700
Message-ID: <20261218065711.483203-1-xmei5@asu.edu>
X-Mailer: git-send-email 2.43.0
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

An xfrm interface copies the lower device's needed_headroom verbatim in
xfrmi_dev_init().  The field is an unsigned short and xfrmi_dev_setup()
leaves hard_header_len at 0, so LL_RESERVED_SPACE() can reach 65536 - more
than the u16 skb->network_header can hold.  skb_reset_network_header() then
truncates it to 0, skb_network_offset() goes negative, and the unsigned int
__skb_pull() in neigh_connected_output() turns that into a ~4 GiB forward
pull.  __skb_flow_dissect() dereferences the result.

The lower device is attacker-supplied: netkit takes IFLA_NETKIT_HEADROOM as
a bare nla_get_u16(), so CAP_NET_ADMIN in an owned user namespace is enough
to create it and the xfrm interface on top of it.  A VLAN on the netkit
device launders the same value through a device that does not set
IFF_PHONY_HEADROOM, so honouring that flag would not be sufficient.

Cap only needed_headroom, with ip_tunnel_limit_headroom(), which already
guards the same computation in ip_tunnel_bind_dev(),
ipip6_tunnel_bind_dev() and ip6_tnl_link_config().  The adjacent
needed_tailroom copy needs no cap: it only sizes the allocation, and
skb->tail and skb->end are unsigned int, so a large value wastes memory
rather than truncating an offset.  Transmit still expands the skb when a
packet needs more headroom.

  BUG: unable to handle page fault for address: ffffed1024448000
  #PF: supervisor read access in kernel mode
  Oops: Oops: 0000 [#1] SMP KASAN NOPTI
  CPU: 0 UID: 1000 PID: 201 Comm: exploit Not tainted 7.4.0-rc6+
  RIP: 0010:__skb_flow_dissect (net/core/flow_dissector.c:1215)
  Call Trace:
   <TASK>
   __xfrm_decode_session (net/xfrm/xfrm_policy.c:3525)
   xfrmi_xmit (net/xfrm/xfrm_interface_core.c:570)
   dev_hard_start_xmit (net/core/dev.c:4088)
   __dev_queue_xmit (net/core/dev.c:5104)
   neigh_connected_output (net/core/neighbour.c:1665)
   ip_finish_output2 (net/ipv4/ip_output.c:236)
   __ip_finish_output (net/ipv4/ip_output.c:296)
   ip_output (net/ipv4/ip_output.c:437)
   udp_send_skb (net/ipv4/udp.c:1200)
   udp_sendmsg (net/ipv4/udp.c:1481)
   __sock_sendmsg (net/socket.c:798)
   __sys_sendto (net/socket.c:2281)
   do_syscall_64 (arch/x86/entry/syscall_64.c:61)
   entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:130)
  Kernel panic - not syncing: Fatal exception in interrupt

Cc: stable@vger.kernel.org
Fixes: f203b76d7809 ("xfrm: Add virtual xfrm interfaces")
Reported-by: co+ea8c0b8f07b41260@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
 net/xfrm/xfrm_interface_core.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/xfrm/xfrm_interface_core.c b/net/xfrm/xfrm_interface_core.c
index 52c0dc28ea74..9c06d420e336 100644
--- a/net/xfrm/xfrm_interface_core.c
+++ b/net/xfrm/xfrm_interface_core.c
@@ -791,7 +791,8 @@ static int xfrmi_dev_init(struct net_device *dev)
 	dev->hw_features |= XFRMI_FEATURES;
 
 	if (phydev) {
-		dev->needed_headroom = phydev->needed_headroom;
+		dev->needed_headroom =
+			ip_tunnel_limit_headroom(phydev->needed_headroom);
 		dev->needed_tailroom = phydev->needed_tailroom;
 
 		if (is_zero_ether_addr(dev->dev_addr))
-- 
2.43.0

