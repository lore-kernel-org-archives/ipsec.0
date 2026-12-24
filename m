Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.222
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798114436;
	b=BphjhrMKpc3Rr1Di4EOsLoij2Umxc5j8zC3goabiXQYx3JT+n/VWg+1BuE+UPNyTwx/C
	 P2XUfB47KHl8Ka+RZmlkePgNkoo9Nge0kPPXwYQ54FO5x1icWATO/glAflI6stiWsVcRn
	 bYK5Hdh/Dg7t17pDYT7fVSlm2izy6cSC4X5I5XfaEz2M87lII39vI420XfmVscZcdYc8S
	 YrYZxSpqWXQlIYJZUW0Zk1fwQ2xoZaijcde/x4S5wO+9k/VxYGH01x12zfhQy0WCR7t1y
	 PCGVJjVwB5MS1xOZkbTUo+p8XjyfmnSyGSrVaA9uEgSYq2A3E8MuwlVMrVQPlfDze9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798114436;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=avoi4YPZg51WOCb+N2ojMK6AeI1aQOZmoyUudSK4d6A=;
	b=EGD+a5zxZYdw6E19ejaTfP4OC2QeQF91kAobd456jPm1dhlnGhQ39nWnwvtuZ2Qv+AdQ
	 sRIrjrrMJzLQfhLa2NOmNuX/dQpUOZaxuMtdJ7xg/XYiD/19Y5J4DCrOMENp1b/zzbXF9
	 Mvz13GXrhz3IILpDi+hSYTdaFGnIKrTkSZWwHA3Jw6ocKFKPksYrpfFaCk33TgrNVCRpq
	 LfAmSqMHWFZfe4R14hUjN2C8Hz4UOjsK0jDpqTfNKfUe/2v7/c4X8dAHxn2vour1aoZtb
	 D82ILq/0RULowbUXUlBZ+RimcGl5aZerKGz+sMgl2XA80S/lLBWbtiANl5C3Yz4rtfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=RsqNA98C;
	arc=none smtp.remote-ip=113.46.200.222
Received: from canpmsgout07.his.huawei.com (canpmsgout07.his.huawei.com [113.46.200.222])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D26A606A33C
	for <ipsec@lists.linux.dev>; Thu, 24 Dec 2026 12:13:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D26A606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=RsqNA98C
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=avoi4YPZg51WOCb+N2ojMK6AeI1aQOZmoyUudSK4d6A=;
	b=RsqNA98CvFEL2JyJpnuUI+oxG2Bcxik9kTpOm1iJbWwxZ6SZwLKyumkPW55lSMRo1hPaI1dAC
	J3O13Q4AijbKrHs91XYMqGGT9VGovoRn90oS3AoQZOX75zouukHcn5OJlwTTLdf7/1GFynG0EPR
	JNuYqJRB7EelQTe/q/yzOwM=
Received: from mail.maildlp.com (unknown [172.19.163.163])
	by canpmsgout07.his.huawei.com (SkyGuard) with ESMTPS id 4jw75X6yKjzLlTS;
	Thu, 24 Dec 2026 20:12:00 +0800 (CST)
Received: from kwepemk100014.china.huawei.com (unknown [7.202.194.62])
	by mail.maildlp.com (Postfix) with ESMTPS id D51E640563;
	Thu, 24 Dec 2026 20:13:44 +0800 (CST)
Received: from huawei.com (10.50.85.128) by kwepemk100014.china.huawei.com
 (7.202.194.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 24 Dec
 2026 20:13:44 +0800
From: Yue Haibing <yuehaibing@huawei.com>
To: <steffen.klassert@secunet.com>, <herbert@gondor.apana.org.au>,
	<davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <willemb@google.com>, <horms@kernel.org>,
	<sd@queasysnail.net>, <yumike@google.com>
CC: <netdev@vger.kernel.org>, <ipsec@lists.linux.dev>, <yuehaibing@huawei.com>
Subject: [PATCH net 0/3] esp6: fix IPv6 ESP UDP encapsulation crypto offload
Date: Thu, 24 Dec 2026 20:37:54 +0800
Message-ID: <20261224123757.3782888-1-yuehaibing@huawei.com>
X-Mailer: git-send-email 2.34.1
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
X-ClientProxiedBy: kwepems100002.china.huawei.com (7.221.188.206) To
 kwepemk100014.china.huawei.com (7.202.194.62)

This series fixes IPv6 ESP crypto offload with UDP encapsulation.

Patch 1 fixes a NULL pointer dereference in esp6_xmit().  esp6_xmit()
calls esp6_output_head() before initializing esp.esph, so
esp6_output_head() -> esp6_output_udp_encap() writes the UDP header
through an uninitialized pointer.  esp6_xmit() also overwrote esp.esph
after esp6_output_head() returned, losing the pointer updated by the
headroom adjustment.

Patch 2 fixes the UDP-encapsulated output packet format, which was not
updated when IPv4 got the corresponding support in 447bc4b1906f.  On
the crypto offload path, esp6_output_udp_encap() writes skb_mac_header()
even though it does not point to the outer IPv6 next-header,
esp6_xmit() skips esp6_output_head() for hardware-offloaded GSO
packets, and the outer IPv6 next-header and ESP sequence number after
the UDP header are not set.  The next-header and sequence number
updates are also applied on the CRYPTO_FALLBACK path.  Patch 2 depends
on patch 1.

Patch 3 adds an rtnetlink selftest using netdevsim.  It verifies the
emitted packet format, including the outer IPv6 UDP next-header, UDP
port 4500 and ESP SPI/sequence number, and repeats the check with
esp-hw-offload disabled to cover the fallback path.

The issues were found during code review of the IPv6 ESP offload path;
there is no production or syzbot report.  With the reproducer in patch
1, an unpatched kernel panics in esp6_output_head():

  BUG: kernel NULL pointer dereference, address: 0000000000000004
  RIP: esp6_output_head+0xdf/0x520 [inline esp6_output_udp_encap]

With the series applied, the offload and fallback packets have the
expected UDP/ESP headers, non-encapsulated offload is unchanged, and
`rtnetlink.sh -t kci_test_ipsec_offload_udp6` passes.

Yue Haibing (3):
  esp6: fix uninitialized esp header pointer in crypto offload
  esp6: fix IPv6 ESP UDP encapsulation crypto offload
  selftests: net: test IPv6 ESP UDP encapsulation offload

 net/ipv6/esp6.c                          |   4 +-
 net/ipv6/esp6_offload.c                  |  21 ++-
 tools/testing/selftests/net/rtnetlink.sh | 181 +++++++++++++++++++++++
 3 files changed, 201 insertions(+), 5 deletions(-)

-- 
2.43.0

