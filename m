Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796056421;
	b=LwocMzVCXnYkk2O1i1QeQpPz3op5XpQ3DXx66PHAdZwXIOuwjk8uE6AxtjK8AbYMGJ5R
	 2Y/R78xw7Bq/HsnznfkNIkARKskPExvMlMpjTxX4F9BAUN9cQNNrhuFKPFmrESkek7gtQ
	 k7Tp97oNwn7neiq6G1lI4WnjZL6Sg/3wHXPHZxqP67M4NhK2V1yXeLrrPd6K4dwWgYXs6
	 ztXgxomPwbmVftSVBrVhfg5DGf0TTbwC6lFRycD0o8dv8iDuwBWBwzwtClkXnv4UEApRG
	 gvxl0IWoUNK+0tSiZngM/OH7Vs+BVbCy0C5lYRMee5IJxhYoNYA/sRldCuHMQ8pLphw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GGfO0ZA8rL4h6k1idTbB3N6xt1dPa1dwOyHqV6jefKA=;
	b=FvUEMcgnhO29NbH+GcYRzcJAnQfLe1rEJEgfTj8Js1T//htauAYmEm0ahFaSwb+irJcO
	 tAKCB2yILjZQ8iePEAVoyY54lWsMgCZEfGwZegEQETPXbww5vfoh/8DvxTIikPWm2QXrX
	 q5E9sHC0ctTLBAaUQ+Co2ITRE9Tt+JLdAcL7USXxeuQsVNxbuZyqiQKiFiR4YSEISiB8R
	 QY1LQd9qWwlPay+NH+FXNRVAEpg3dmc4I4mWVMwWYHktn0rWDCSP2mFqLzxQn3cF4ajSM
	 Y6nEx1T10CtAW+ELcEBu8KF8B3cP06gPTk758bOLNl79LkDu3qMyGLjbKOHiLw2vmGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wdNF56rx;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42FBB606A32F
	for <ipsec@lists.linux.dev>; Mon, 30 Nov 2026 16:33:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42FBB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wdNF56rx
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-89d6bd67045so4919385b3a.0
        for <ipsec@lists.linux.dev>; Mon, 30 Nov 2026 08:33:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796056418; x=1796661218; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GGfO0ZA8rL4h6k1idTbB3N6xt1dPa1dwOyHqV6jefKA=;
        b=wdNF56rxV56FoXMHpW9xsrDkWO7LI4djBRSz0w6YxFRdeNDn6QY4102ebJ8xMYj6yf
         V8L12Y2w/5T8edCLDdt+DVqcv189MwAEfuGA78+GzzdE5QTVs4xq/GfZaXBYXmwpxUQj
         STv2X6arMUMX1+Ft8xcZ2fyySYydk6la0LYXSltYpmVQce2EwNI4hzbKjQqC4Ct9Bd05
         P8xLaNJGc3XGkNuhEy63UFK9Yghd+6twOZxEJ5sL500i6wIjkUwXZ5ZDbjK2EVa0xonh
         vzpZB8UKenYaVtx8Q21BltbRg/uQVwWridorykYfiTuXcew6KKlxuoWo/b1Vcncp3Nnh
         +DQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056418; x=1796661218;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GGfO0ZA8rL4h6k1idTbB3N6xt1dPa1dwOyHqV6jefKA=;
        b=NyLlXpRlF4+FIxLbzD8Dfd8aTJp08z9ZgdsdxsWgOkyS3Xqa5W8wjYgPhYFq/thZEU
         4+SF9OHK4XCyv9vtezV0fRDJAKeH1hO740MlUGjEg2hYLp6XhlgElADTRB0xNvqvz24y
         dxZuPaUFw5dU+H4SQu6aupCrdtAi+X0qB+QKUrSqs05HAhDQt3+0kdWBBK1EJ8rxu3I6
         m/iky93sqaLjsYYzig+m+w/9cTrD0fExoIh4s60ELxMAJVCq665PHoyljjTQ6TtQBKBU
         1Lm5vx67TCXTKfKJBP1wewiPz7KuYinDLuC4q8S88hf5+tiddgkkDcixCh0jqbM2Vsx5
         xBSw==
X-Forwarded-Encrypted: i=1; AL+hErGReyOVNSr+jljDh6AZyvTi9z/EnesWj7UCKVqIsw//3MWIhU+hXvE1EXq5XXH3Nmk/SQSEJA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+Qx9/csso3MmerMqJOTltclovwLjHbl6lEoiXw8O/gapbNk/io
	2kvaBrXa3nJG41DslQegYVleE5sirylxulIELmtREtybmmJAhHbZbHu2
X-Gm-Gg: AZFdTZeb/ydWgLI2J+mJJpAjO8rivgKzX69IvLIubggaOFCdw4FIUa6Jj/lsUntmZkq
	V6Hzwf9rJJTazOrI4YwHNu3jqurmBw/HiQVgangv+ZNgcglZxVzh6P2/Nhcp9HYxXjNkAV61/IY
	1h3dLEHrmLbyLC7ID8CJEaq6RcKORUIEy7/4nKoKeR8A64nYCFCG8ZflTf7jeykm0e8FnfuOAhv
	4UB7ev9+ToQBA8P4dFiPotXy6V8Gds3WA+f/wWDdkiQIimlP2C2ssTn7WUeCFmXf8N5f6YB/U23
	ID9rEJFA6B+/hEO0qLuPMQ71HaZw/wZoBBIHkFbvIKE++XQIQVPO2wJEW0Xrpa3T5ZBhdv1yTF9
	w5biL1v4SsCDHvPXaT2dtzwb70L7enSNMI2ubq93KsuKBf2/N2m0zqKIVF5VQ0zh3YYDkVmUH4g
	1VDDfFWYFT6YCRnM0ZBUz0X4kNzw4rKd//XpcNjUkdb1Q89MIS8ZIpPP0BYuc11T4b68apDPFpS
	aDMthFuIaHR/7No2UNhOyyVxM/oXiCsXMJ052mnfOM7ckFZ8OspJ6mXfwRVM52nIQt9+eXLji5B
	cl/f/n0PsKYXoc9mOj92z6E3XgqtymqoY0sfn2XvYztIv96ljnXCPo0=
X-Received: by 2002:a05:6a00:13a2:b0:8b6:ac2e:a340 with SMTP id d2e1a72fcca58-8c7dd306849mr25018737b3a.16.1796056418058;
        Mon, 30 Nov 2026 08:33:38 -0800 (PST)
Received: from dl380p.taila420a2.ts.net ([240b:10:ff26:df00:7436:b499:3aa7:ccac])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45756sm18201395b3a.27.2026.11.30.08.33.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:33:37 -0800 (PST)
From: Yasuaki Torimaru <yasuakitorimaru@gmail.com>
To: steffen.klassert@secunet.com,
	herbert@gondor.apana.org.au
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH ipsec] xfrm: account each XFRMA_MIGRATE attribute in xfrm_migrate_msgsize()
Date: Tue,  1 Dec 2026 01:33:21 +0900
Message-ID: <20261130163321.2863669-1-yasuakitorimaru@gmail.com>
X-Mailer: git-send-email 2.54.0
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

xfrm_migrate_msgsize() sizes the migrate entries as a single
XFRMA_MIGRATE attribute holding num_migrate structures, but
build_migrate() emits one XFRMA_MIGRATE attribute per entry through
copy_to_user_migrate().  The estimate is short by one attribute header
for every entry after the first: 4 * (num_migrate - 1) bytes, up to 20
bytes for XFRM_MAX_DEPTH entries.

The slack in the skb head usually hides this.  When the skb gets less
than 4 * (num_migrate - 1) bytes of tailroom beyond the requested size,
the last nla_put() in build_migrate() fails with -EMSGSIZE and
xfrm_send_migrate() hits BUG_ON(err < 0).

On v7.4-rc4 with x86_64_defconfig plus CONFIG_XFRM_MIGRATE=y (and
CONFIG_XFRM_SUB_POLICY not set), an XFRM_MSG_MIGRATE request with three
entries, XFRMA_KMADDRESS and XFRMA_ENCAP asks for 384 bytes, gets 384
bytes of tailroom and writes 392:

  kernel BUG at net/xfrm/xfrm_user.c:3670!
  Oops: invalid opcode: 0000 [#1] SMP PTI
  CPU: 0 UID: 1000 PID: 71 Comm: migrate_poc Not tainted 7.4.0-rc4 #4 PREEMPT(lazy)
  RIP: 0010:xfrm_send_migrate+0x382/0x3b0
  Call Trace:
   <TASK>
   km_migrate+0x90/0xe0
   xfrm_migrate+0x472/0x790
   xfrm_do_migrate+0x29b/0x380
   xfrm_user_rcv_msg+0x19d/0x3d0
   netlink_rcv_skb+0x57/0x110
   xfrm_netlink_rcv+0x2c/0x40
   netlink_unicast+0x278/0x3a0
   netlink_sendmsg+0x21d/0x460

The request needs CAP_NET_ADMIN over the network namespace only; the
trace above is from uid 1000 after unshare(CLONE_NEWUSER | CLONE_NEWNET).
The caller first adds a policy with one transport mode ESP template; no
state is required.  SADB_X_MIGRATE on PF_KEY ends up in the same
xfrm_send_migrate() through km_migrate(), without an encap template.

Whether the BUG_ON() is reached depends on the tailroom that
nlmsg_new() actually gets, which follows the cache line size,
NET_SKB_PAD, sizeof(struct skb_shared_info) and MAX_HEADER
(CONFIG_WLAN, CONFIG_MAC80211_MESH, CONFIG_HYPERV_NET=y and the IP
tunnel options), and on CONFIG_XFRM_SUB_POLICY, which adds
XFRMA_POLICY_TYPE.  On x86_64 the BUG triggers with three entries,
XFRMA_KMADDRESS and XFRMA_ENCAP when MAX_HEADER is 144 and
CONFIG_XFRM_SUB_POLICY is not set, and with two entries,
XFRMA_KMADDRESS and XFRMA_ENCAP when MAX_HEADER is 80 and
CONFIG_XFRM_SUB_POLICY=y; the x86_64 distribution kernels tried do not
hit it.  The unmodified distribution kernels Fedora 45
7.3.6-300.fc45.ppc64le, Fedora 45 7.3.6-300.fc45.s390x and AlmaLinux 9
5.14.0-741.27.1.el9_9.ppc64le hit it from an unprivileged user
namespace, with five entries and XFRMA_ENCAP (Fedora ppc64le, s390x)
or six entries, XFRMA_KMADDRESS and XFRMA_ENCAP (Fedora and AlmaLinux
ppc64le).  AlmaLinux 9 sets CONFIG_PANIC_ON_OOPS=y and panics.

Count each entry as its own attribute.

This was found by an AI code review agent (Claude Code,
claude-mythos-5-2) while reviewing the BUG_ON(err < 0) sites in
xfrm_user.c.  It was not hit on a production
system, and there is no syzbot report.  It was confirmed in QEMU with a
userspace reproducer that adds the policy and sends XFRM_MSG_MIGRATE;
reproducing it needs no kernel modification or error injection.  With
the fix applied on x86_64, all 24 combinations of 1..6 entries with and
without XFRMA_KMADDRESS and XFRMA_ENCAP succeed with and without
CONFIG_XFRM_SUB_POLICY.

Fixes: 5c79de6e79cd ("[XFRM]: User interface for handling XFRM_MSG_MIGRATE")
Cc: stable@vger.kernel.org
Signed-off-by: Yasuaki Torimaru <yasuakitorimaru@gmail.com>
---
Testing, all in QEMU (the reproducer is available on request):

- v7.4-rc4 (4f069ab1ec24), x86_64_defconfig + XFRM_MIGRATE, without the
  patch: BUG as above, as root and as uid 1000 in a new user namespace.
  The same boot runs a one-entry request first, which succeeds.
- Same kernel with the patch: all 24 combinations succeed as root, and
  the three-entry case succeeds from the user namespace.
- Same kernel with XFRM_SUB_POLICY=y: all 24 combinations succeed.  A
  debug printk showed 384 bytes of tailroom for requests up to 384
  bytes and 704 above that.
- XFRM_SUB_POLICY=y with CONFIG_WLAN not set: BUG with two entries,
  XFRMA_KMADDRESS and XFRMA_ENCAP, as root and as uid 1000; with the
  patch, all 24 combinations and the uid 1000 cases succeed.
- Unmodified distribution kernels with their own xfrm_user, 24
  combinations each: Fedora 45 7.3.6-300.fc45.ppc64le hits the BUG with
  (5 entries, ENCAP) and (6 entries, KMADDRESS, ENCAP); Fedora 45
  7.3.6-300.fc45.s390x with (5 entries, ENCAP); AlmaLinux 9
  5.14.0-741.27.1.el9_9.ppc64le with (6 entries, KMADDRESS, ENCAP),
  followed by a panic.  Each also from uid 1000 in a new user namespace.
  The x86_64 kernels Debian 7.3.6+deb14, Arch 7.3.6-arch1-1, openSUSE
  Tumbleweed 7.3.5-2-default, Fedora 7.3.6-300.fc45, AlmaLinux
  5.14.0-741.27.1.el9_9 and 6.12.0-264.21.1.el10_3 did not hit it.
  Ubuntu 7.0.0-44 and 6.8.0-151 have XFRM_MIGRATE disabled.
- PF_KEY SADB_X_MIGRATE on the Fedora ppc64le kernel: 12 combinations
  without BUG, each delivering an XFRM_MSG_MIGRATE without encap.

Not tested: the patch on ppc64le and s390x, stable trees, and the
ppc64el and s390x kernels of Debian, openSUSE and Ubuntu.

checkpatch.pl is clean.

Tool use: Claude Code with claude-mythos-5-2 found the problem and wrote
the reproducer, the test scripts, this change and the first draft of
this changelog; claude-opus-5-5 revised the changelog after review.  I
reviewed the change and the results.

 net/xfrm/xfrm_user.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/xfrm/xfrm_user.c b/net/xfrm/xfrm_user.c
index 217f65faa2bd3..8e8c162c94858 100644
--- a/net/xfrm/xfrm_user.c
+++ b/net/xfrm/xfrm_user.c
@@ -3603,7 +3603,7 @@ static inline unsigned int xfrm_migrate_msgsize(int num_migrate, int with_kma,
 	return NLMSG_ALIGN(sizeof(struct xfrm_userpolicy_id))
 	      + (with_kma ? nla_total_size(sizeof(struct xfrm_kmaddress)) : 0)
 	      + (with_encp ? nla_total_size(sizeof(struct xfrm_encap_tmpl)) : 0)
-	      + nla_total_size(sizeof(struct xfrm_user_migrate) * num_migrate)
+	      + nla_total_size(sizeof(struct xfrm_user_migrate)) * num_migrate
 	      + userpolicy_type_attrsize();
 }
 

base-commit: 1213df0bc5993e479706c5eba5830243d778f164
-- 
2.54.0

