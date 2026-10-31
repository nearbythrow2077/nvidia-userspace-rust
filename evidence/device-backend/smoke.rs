#[path = "../../src/linux_backend.rs"]
mod backend;
fn quote(value: &str) -> String {
    let mut result = String::from("\"");
    for ch in value.chars() {
        match ch {
            '"' => result.push_str("\\\""),
            '\\' => result.push_str("\\\\"),
            '\n' => result.push_str("\\n"),
            '\r' => result.push_str("\\r"),
            '\t' => result.push_str("\\t"),
            ch if ch.is_control() => result.push_str(&format!("\\u{:04x}", ch as u32)),
            ch => result.push(ch),
        }
    }
    result.push('"'); result
}
fn main() {
    match backend::connect(0xffff_ffff) {
        Ok(session) => {
            println!("{{\"status\":0,\"version\":{},\"input_flags\":4294967295,\"cards\":[", quote(backend::DRIVER_VERSION));
            for (index, card) in session.devices.iter().enumerate() {
                if index != 0 { println!(","); }
                println!("{{\"pci_domain\":{},\"pci_bus\":{},\"pci_device\":{},\"pci_function\":{},\"minor\":{},\"device_id\":{},\"subsystem_id\":{},\"uuid\":{},\"name\":{},\"vbios\":{},\"bus_id\":{}}}", card.pci_domain,card.pci_bus,card.pci_device,card.pci_function,card.minor,card.device_id,card.subsystem_id,quote(&card.uuid),quote(&card.name),quote(&card.vbios),quote(&card.bus_id));
            }
            println!("]}}");
        }
        Err(code) => println!("{{\"status\":{code}}}"),
    }
}
